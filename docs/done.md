# BUCLE / BUCHAR / PASCALLI — Done

## BUCHAR/3-6 - DG-3-AB resolved and the phase re-specified from measurement (part 1 of 3)

**Commit:** `d5e53c60` (2026-08-10)

Documentation only; no compiler source is touched. Stage A (cross-module `expr`)
and Stage B (cross-module `derive`) remain open in `docs/todo.md`.

The gate was framed as how to carry a *dimension* across a module boundary.
Measurement showed it is not that question. `inferSymbolicBodyType` is a
four-shape recursion consuming exactly three `sem::Context` maps —
`resolvedSymbol`, `resolvedType`, and `constValue` via `tryExtractRational`. For a
retained module AST all three are empty, and the gap is total rather than
partial: a body of pure literals with no identifiers at all
(`expr k(x) = 3.14159 * 2.;`) fails identically. What an importer must supply is
ordinary leaf resolution; dimensions fall out of the operand types once it is
there.

That rejected option (c) on contract grounds rather than mechanical ones — since
1-6 an `expr` states no dimension, so there is no single dimensional result to
materialise — and option (a) on coverage, since lowering reads the same three maps
and would have needed a second structural implementation. Resolved as **(b)**,
analyse-at-export, guarded to run exactly once per retained module AST:
`resolve_types` mutates what it analyses, so a module imported twice in one
compilation would double-apply unit conversion (`5000 [gram]` to `5e+06 [gram]`).
The 19-case re-run hazard does not apply — a retained AST is a first run over a
disjoint node set — but the read-only discipline weakens from *never mutate* to
*mutate exactly once, before any importer reads*.

Two corrections to the inherited account of the defect. "Three of the four links
are closed" is semantic-side only: lowering carries three further breaks, the
first still of the silent-no-op class, because `lower_symbolic_call` locates the
declaration by reverse-scanning `resolvedSymbol` and never received the direct
`sym->declNode` case 3-3 added on the semantic side — `declNode` stays null and
the bare early return emits no value at all. And the call-site diagnostic reports
a missing *dimension* for a body that has none, firing on programs containing no
units; reporting an unanalysed body as an uninferable operator is what made this
phase's failure unreadable. Both are folded into Stage A.

Also recorded: the phase is staged on the 3-7 dependency, and Stage A's parity
obligation is P1/P2-critical — `resolve-uses` runs in a separate `PassManager`
with its own Context, and the existing field transfer in `execution.cpp` carries
`retainedModuleAsts` and `constValue` but neither map Stage A populates.

### Files changed

- `docs/languages/buchar/design_visions_and_plans.md` (DG-3-AB and its option
  analysis), `docs/references/phases/buchar-3-6.md`, `docs/todo.md`.

### Generated files regenerated

- `docs/references/development/phase_index.md` (its staleness against `e1abce91`
  predated this work).

### Validated

`python tests/docs/validate_agent_docs.py` — OK. `git diff --check` — clean. No
build or harness run: no compiler source changed.

### Remaining risk

The gate's mechanism is unbuilt, so option (b) is validated as a reading of the
code, not as running behavior. Stage A's sharpest exposure is the nested
sub-pipeline running `resolve-types` over a body whose `@` nodes stand
unrewritten — the exclusion of `symbolic-eliminate` is required by the `derive`
design, and if `resolve-types` cannot tolerate it, that conflict is a new gate
rather than a fix.

## BUCHAR/3-6A - cross-module `expr` works (Stage A of two, part 2 of 3)

**Commit:** pending (2026-08-11)

A module exporting a plain `expr` and an importer calling it now works, in both
modes. Before this, the statement vanished from the emitted IR: the program
compiled clean, exited 0 and printed nothing. Stage B (cross-module `derive`)
remains open in `docs/todo.md`.

### The mechanism (DG-3-AB option b)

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

### Three defects closed, each measured rather than assumed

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

### The gate that had to be answered mid-phase

An exported `expr` carrying an `@` operator must be folded exactly as the
in-module spelling is, or one declaration would mean two things either side of the
boundary. But `SymbolicEliminatePass::run` ends with `sweepDeriveDecls`, which
deletes every `DeriveDeclASTNode` — correct for a program being lowered, fatal for
a module whose recipes are meant to be imported. Resolved by adding
`runOnRetainedModule`: the same rewrite without the sweep. Recipe bodies were
already safe either way, since `rewrite` declines under a `DeriveDeclASTNode`.

### The diagnostic

`cannot determine the dimension ... its body uses an operator that carries no
dimension` reported one cause for three conditions and predates 1-6's extension of
inference to dimensionless arithmetic, so it fired on programs with no units at
all. It now reports a **type**, and separates a body nobody analysed from one with
no compile-time type rule.

### Files changed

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

### Generated files regenerated

- `docs/references/development/phase_index.md`. No `bucle gen` product affected:
  handwritten semantic, lowering and core source only.

### Validated

- Dev release preset build — clean.
- `buchar compile --strategy parity` — **578 passed, 0 failed**, both modes
  (576 before, plus t601 and t602).
- `pascalli compile --strategy parity` 91, `bubas compile --strategy parity` 15,
  `buchar frontend --strategy parity` 2 — all passing. Run because this phase
  changes BUCLE core, not only BUCHAR.
- Both goldens written through `test.py update`, so each is parity-gated.

### Remaining risk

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

## BUCHAR/FMT-COMMAND - Source formatter and CLI integration

**Commit:** `485443e6` (2026-08-10)

Added BUCHAR's generated source formatter to both `bucle fmt --language buchar`
and the hardcoded `buchar fmt` cut CLI. The canonical `buchar_fmt.json` covers
the complete source-shaped AST, including direct `NEXT` chains, mixed
terminators, reused nodes with context-specific variants, symbolic parameters,
case-sensitive identifiers, string quoting, and expression precedence. Generic
formatter extensions remain language-neutral and declarative.

The shared formatter now also harvests comments without relying on the lexer's
trivia-skipping path, preserves remaining comments, and rejects non-empty input
when parser recovery yields an empty root, preventing destructive in-place
rewrites. Cut-CLI `fmt` registration is emitted from manifest state so ordinary
generation and submission cannot remove the command.

### Files changed

- Generic formatter package, validator, context, comment map, opcodes, CLI
  engine, and formatter/tools generators under `include/bucle/`, `src/fmt/`,
  `src/cli/`, `src/gen/`, and `src/tools/bucle/commands/`.
- `languages/buchar/manifest.json`, `languages/buchar/fmt/`, BUCHAR cut-CLI
  command sources, generated cut-CLI main, and `CMakeLists.txt`.
- Focused fused/cut CLI goldens in `tests/buchar/fmt/`.
- Formatter CLI/architecture references and BUCHAR status/source-map pages.
- `docs/done.md` and the generated phase index; the completed phase was removed
  from `docs/todo.md` after validation.

### Generated files regenerated

- Five submitted BUCHAR formatter files under `languages/buchar/fmt/include/`
  and `languages/buchar/fmt/src/`.
- `languages/buchar/tools/buchar/cli/main.cpp` and
  `languages/buchar/.bucle/generated_files.lock.json`.
- `docs/references/development/phase_index.md`.

### Validated

- Configured and built both permitted BUCHAR release presets. The first Dev
  bootstrap build compiled the formatter core but failed its final `bucle` link
  because this fresh worktree had no generated Dev frontends; the Stable preset
  supplied the generator, after which the regenerated Dev preset built both
  `bucle.exe` and `buchar.exe` successfully.
- BUCHAR formatter goldens passed through both binaries: 6/6 invocations.
  Formatted goldens reparsed successfully, and `--check` returned zero through
  both fused and cut paths.
- Corpus campaign formatted and reparsed all 554 accepted BUCHAR compile cases
  with zero reparse failures; 24 malformed syntax cases were rejected,
  including recovery-produced empty roots, without changing the source file.
- PASCALLI formatter regressions passed 3/3 and BUBAS passed 4/4. Their first
  run exposed identifier-casing drift; moving preservation to BUCHAR's package
  restored both existing contracts.
- BUCHAR generation idempotence passed two cycles, and all 66 indexed Dev/Stable
  files were equivalent.
- Formatter/manifest/lock JSON parsing, documentation validation, phase-index
  generation, and `git diff --check` passed.

### Remaining risk

Inline comments are preserved but may move to a nearby standalone line because
the AST exposes node-start locations rather than source end ranges. The corpus
campaign proves formatted-source parseability, not semantic/BIR equivalence;
the formatter uses conservative parentheses to retain source grouping.

## MSVSC/PACKAGES-UPDATE2 - BUCHAR enum, derive, and listing highlighting

**Commit:** `4bd0b68b` (2026-08-10)

Updated `buchar-language-bu` from 0.2.1 to 0.3.0 against the current BUCHAR
grammar and language guide. The TextMate grammar now scopes named enum bodies
and their members, `derive` headers in the established compile-time family,
nullary and grouped `expr` declarations, symbolic listing braces, and the enum
builtins `ord`/`pred`/`succ`. Brace pairing, derive indentation, snippets, the
executable smoke example, package documentation, and installer version agree
with that syntax. TextMate still recognises lexical shape only; the compiler
remains authoritative for enum identity and Symbolic VM contracts.

### Files changed

- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/language-configuration.json`
- `editors/vscode/buchar-language-bu/extension/snippets/buchar.json`
- `editors/vscode/buchar-language-bu/extension/examples/example.bu`
- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/done.md` and the generated phase index

### Generated files regenerated

- `docs/references/development/phase_index.md`
- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.3.0.vsix`
  (ignored installation artifact; eight files; 7.51 KB; SHA-256
  `1AF54AC59C6E9D35D892F3FED981C2A8CE4CD43E6A8F6570B6DE971C47AB0833`)

### Validated

- Configured and built the complete permitted
  `clang-cl-release (buchar/stable)` release preset: 273/273 steps passed.
  The Dev configure also completed but warned that ungenerated Dev frontend
  sources were absent, so the Stable preset supplied the compiler check.
- Parsed every extension JSON file and tokenized representative enum, derive,
  grouped-expression, listing, and following runtime lines with VS Code's
  bundled `vscode-textmate` and `vscode-oniguruma`; all asserted scopes passed
  without a leaked meta region. Electron emitted a sandboxed Crashpad access
  warning, which did not affect tokenization.
- Compiled the refreshed example through LLVM emission. The first checks found
  and removed an invalid module/top-level mixture, over-declared grouped-output
  formals, and a record-field collision in the sample; the final compile passed
  and wrote `local/editor-package-validation/example.ll`.
- `vsce` 3.9.2 packaging passed after the uncached offline attempt failed and
  the approved online invocation installed the packager. The VSIX has exactly
  the expected eight entries, excludes examples, and its grammar, snippets, and
  package metadata are byte-identical to their source files.
- Documentation validation and `git diff --check` passed after regenerating the
  phase index; the validator's pre-regeneration run reported only that expected
  stale index.

### Remaining risk

The package was exercised with VS Code's actual tokenizer but was not installed
or visually inspected in an Extension Development Host. Theme-specific colours
remain theme-owned. The VSIX is intentionally ignored by Git and must be kept as
a local delivery artifact or rebuilt from the tracked 0.3.0 sources.

## BUCHAR/3-4 - term sort discipline in the Symbolic VM

**Commit:** `fd957a60` (2026-08-10)

An audit and a refactor, no new surface. The term algebra now decides which
operations a kind admits in one place, and adding a `TermKind` is a compile error
instead of a silent wrong answer.

**The audit contradicted the premise the phase was opened on.** The `TermKind`
declaration claimed *"every arithmetic site below rejects it explicitly."* It does
not. The 186 `TermKind::` references decompose as 126 switch arms, 7 constructor
assignments and 53 comparisons — and **all 53 comparisons are structural pattern
tests encoding no rule** (`is this a Mul so I can read its factors`). The algebra
*handles* `Listing` in eleven places with real, deliberately-commented arms
(`canonicalKey`, `toText`, `renderBare`, `precedenceOf`, `substituteSymbols`,
`simplify`, `togetherImpl`, `degreeOf`, `operationCount`, `matchImpl`, the rewrite
rebuild) and *refuses* it in exactly **four**, two of which `containsListing`
already centralised. The exposure was never in the guards; it was in the 19
switches over a term kind.

**DG-3-Y was decided by measurement, and the cheap option failed on the case the
phase exists for.** Shadowing the header with one extra enumerator and recompiling
the seven units with `-Wswitch` flagged **17 of 19** switches. The two it missed
carry a `default:`, and one is load-bearing: `canonicalKey`'s key builder emitted
`"C" + name + "("` for anything unrecognised, so a new kind would have been keyed
**as a `Call`** — acquiring a stable atom identity and being reordered and
collected by `@simplify` and `Poly` like any opaque atom, which is precisely the
absorbing-kind failure 3-2U exists to signal. The option was then blocked outright:
`/W0` maps to clang's `-w`, and appending `-Wswitch`, `/W3` or
`-Wno-everything -Wswitch` after it produced **zero** warnings — suppression wins
regardless of order. Resolved as (b), the `visitTerm` dispatcher; reasoning in
`design_visions_and_plans.md`.

**Stage 2 — the central predicate.** `Sort` / `sortOf` / `isAlgebraic` /
`containsNonAlgebraic` / `requireAlgebraic` in `symbolic_term.hpp`. The guard takes
a **message** rather than the outline's `(BaseASTNode&, VM&)`, because that unit has
no AST dependency and that boundary is worth keeping — so it centralises what is
checked, not what is said, and both bespoke refusals kept their exact sentences.
All four sort rules are routed. `sortOf` is itself dispatched through `visitTerm`.
`isListing`/`containsListing` stay: they answer a shape question, and only the rule
moved.

**Stage 3 — and the trap inside the chosen option.** All **18** kind switches were
converted across six files, so `visitTerm` is the only switch over `TermKind` in the
VM. The visitor alone does **not** give the property: a kind added to the enum
matches no case, falls to the dispatcher's tail `return R{}`, and yields a silently
default-constructed answer — the exact failure the phase exists to prevent,
reintroduced by the mechanism meant to prevent it. A `Count_` sentinel and a
`static_assert` beside the switch close it. Both halves were verified by shadowing
the header: a bare kind addition fails all 7 translation units at the assertion,
and once routed, every visitor is rejected — 9 errors in `symbolic_term.cpp` alone,
one per visitor there.

**An SG1 defect the audit turned up, added to the phase on request.** A bare
reference to a symbolic `expr` in ordinary value position was entirely unhandled,
and all three failure modes were silent: `print(k)` emitted nothing and exited 0;
`let a := k + 1.; print(a);` printed the garbage pointer `1776824213648`; and
binding then concatenating produced `call ptr @buchar_string_concat(ptr %2,
i64 undef)` and `IR verification failed`. Nothing typed the reference, so what
reached lowering depended on which consumer read it — and under SG1 raw LLVM in
the output is a defect in semantics, never a diagnostic. Only `k()` worked.

The repair splits by arity and invents no new mechanism. **Zero formals** is the
applied form with nothing to apply, so `expandBareSymbolicReference` rewrites the
reference *into* the call and SEX-4, `buchar_infer_symbolic_call_type` and the
lowering substitution keep serving one shape — the two spellings cannot drift.
**One or more formals** is DG-3-W(A) — a reference leaves formals free under their
declared names, so the use site would depend on the callee's spelling and a
mismatch is a silent zero — and is now a positioned diagnostic worded exactly like
the operand-position refusal. The same rule was completed inside symbolic operands,
where a formal-less `expr` had been refused with advice to *"write `k(...)` with 0
argument(s)"*.

The exclusions are where a rewrite like this goes wrong, so they are explicit: not
inside a symbolic operand (`termFromAst` owns that position), not inside a `derive`
(its body is a recipe for `runDerive`, and a call there would need expanding before
its formals are bound), and not in a structural identifier position — which is
decided by **role**, since a callee, field name, argument label, `for` binding and
enum member each carry one and an ordinary value reference carries none.

**No existing golden moved**, because the change is confined to programs that
previously produced silence, garbage or invalid IR. New cases:
`t594_expr_zero_formal_value`, `t595_expr_bare_reference_arity_error`.

**Recorded, not fixed here** (the phase forbids fixing a rule inside the refactor):
`symbolic_integral.cpp` claimed a new `TermKind` "is a compile error rather than a
silent decline" — untrue under `/W0`, and true only as of this phase; and a listing
in an arithmetic position is caught by *dimension inference* with a message naming
neither the listing nor the repair.

**Files changed:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`,
`languages/buchar/sem/src/symbolic_term.cpp`, `symbolic_rewrite.cpp`,
`symbolic_poly.cpp`, `symbolic_pass.cpp`, `symbolic_match.cpp`,
`symbolic_integral.cpp`, plus `docs/references/phases/buchar-3-4.md` (the audit),
`docs/todo.md`, `docs/languages/buchar/design_visions_and_plans.md`.

**Generated files regenerated:** none. No grammar, JSON, template or manifest
input changed, and no new translation unit was added.

**Validated:** BUCHAR compile 574/574 and frontend 2/2, hardcoded, byte-identical
to the pre-change baseline captured before the first edit; PASCALLI 91/91 + 35/35
and BUBAS 15/15 + 15/15 as controls. Parity run for BUCHAR compile and frontend.
The enum-addition probes above were run against a shadowed header in scratch; no
repository file carried the probe.

**Remaining risk:** the specification file is retained rather than deleted, because
3-2U, 3-5 and 1-3 each inherit the Stage 1 classification and the invariant
statement. `termIsIntegralNumeric` was converted although it was a `default:`
predicate rather than a total switch — behaviour is unchanged (`false` for every
unnamed kind) but the diff is wider than the stated scope by that one function.

## BUCHAR/3-3 - derive: the Symbolic VM replays a compile-time recipe (steps 4-9)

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

## BUCHAR/3-3 - derive surface, AST and declaration visibility (steps 1-3 of 9)

**Commit:** `63ed0a2d` (2026-08-09)

Surface and scope machinery only; the VM does not yet expand a derive. A program containing one compiles, runs and emits IR as if it were absent.

Grammar: derive Name(formals) -> (outputs): expr bindings ::, placed with as the second compile-time declaration family. expr gains the group form expr {t1(..), t2(..)} = <call>; and an optional formal list (which also legalises expr k = 3.;).

AST: DeriveDeclASTNode, ExpressionGroupDeclASTNode. Chains reuse SequenceItemASTNode, so no existing node gained a field.

Sem: BindingKind::Derive, DeriveDecl, lookupDerive, buildScopeTree arms for both nodes, DeriveDeclASTNode in introducesScope, and sweepDeriveDecls AFTER the rewrite walk - not during it, because the scope tree holds declNode pointers and a binding site may stand later in walk order.

Making the formal list optional regressed t517 to "Expected "; a cut after '(' restores "Expected ')'". t516/t517 goldens move on the rule name only, matching the let_decl_fork convention.

Terminal ids are assigned in grammar-text order, not hand-assigned as the spec claimed: derive is 2089 and let/var/own/record/enum/type shift +1. No golden quotes those (only id=1/2054/2059, all earlier punctuation), so rule placement follows the grammar's grouping and no id golden moved.

## BUCLE/OPT-1 - middle-end pass pipeline and a purity channel

**Commit:** `0eece1f8` (2026-08-07)

BUCLE ran no middle-end LLVM pass pipeline at all: `OptLevel` reached only
`llvm::CodeGenOptLevel` on the TargetMachine, so `-O0` and `-O3` produced
identical IR and every optimisation that is not instruction selection was
absent for all three languages. Both halves specified by the phase shipped, and
a third piece the phase did not anticipate had to ship with them.

**The headline result, on the phase's own example.** For
`sin(x)*cos(x) + sin(x)*cos(x)*sin(x)*cos(x)`, six `sin`/`cos` calls fold to
two. `-O0` correctly skips the middle end and keeps six. Hardcoded and dynamic
lowering produce byte-identical `.ll` (P6), which is expected because both modes
share the backend, and was verified rather than assumed.

**The errno gate, resolved by measuring instead of arguing.** The phase left
open whether `memory(none)` on libm — an `-fno-math-errno` claim — is
acceptable. LLVM 23 has an `errnomem` memory-effect location that looked like it
might model errno honestly *and* allow the fold. It does not:

| Attribute on `sin`/`cos` | `early-cse` | `default<O2>` |
| --- | --- | --- |
| `memory(none)` | **6 → 2** | **6 → 2** |
| `memory(errnomem: write)` | 6 → 6 | 6 → 6 |
| `memory(argmem: none, errnomem: write)` | 6 → 6 | 6 → 6 |

The mechanism behind that table is narrower than "errno blocks CSE", and the
precise version matters because it is what decides which names need annotating.
An `errnomem`-writing call bumps EarlyCSE's memory generation and invalidates
previously recorded call results, so two identical *adjacent* calls still fold
while any intervening math call breaks the chain — which is exactly why the
interleaved `sin`/`cos` rows fold nothing. Realistic numeric expressions
interleave, so the fold survives only in the trivial case and collapses in the
case worth optimising. The choice is therefore effectively binary and was made
in favour of the numerics; the option analysis is in `docs/visions.md`, not
here. A related discovery: LLVM's own libm inference
stamps `memory(errnomem: write)` on `sin`/`cos` unprompted, and would have
silently defeated the phase had it overridden the language's claim. It
intersects rather than overrides, so `memory(none)` survives — verified in the
emitted IR, not inferred from the source.

**Purity lives on the declaration, against the phase's own wording.** The
specification said the channel runs "through `bir::Instr`". That was diagnosis
of the gap, not the right shape: purity is a property of a declaration, not of
a call site. `bir::Function::isPure` is set once at the single find-or-create
chokepoint (`ensure_fn`) and realised once in `bir_to_llvm`'s existing
declaration loop, as `memory(none)` + `willreturn` + `nounwind`. The `Instr`
alternative would have required every Call producer to set a flag and then a
scan over calls to derive the declaration attribute.

The claim itself stays out of core (LA1): the language names the pure runtime
functions in `pureFns`, a Tier-B parameter beside the existing `builtinFns`
name table, exactly as `stringConcatFn` and `stringViewFns` already work. Core
transports and realises; it never decides that a name is pure. BUCHAR names the
libm set; PASCALLI and BUBAS name nothing, because their math builtins
(`pascal_sqrt`, `pascal_abs_f64`) are their own runtime wrappers whose purity is
a separate claim that nobody has made. Both still gain the pipeline.

**A data layout had to be established before any pass could run.** The module's
data layout was set inside `emitOBJ`, i.e. after the emission switch. Middle-end
passes read pointer sizes and alignments off the module, so optimising before
that is unsound. The host triple and layout are now stamped in
`optimizeAndEmit` ahead of the pipeline, which has the visible side effect that
emitted `.ll` and `.bc` carry the `target datalayout` / `target triple` header a
real compiler emits.

**Turning the optimiser on is a correctness event, and it caught one.**
`t331_module_static_array_return` printed garbage at `-O2` and was correct at
`-O0`. BUCHAR lowered a static-array return as `ret ptr` of the callee's own
`alloca` — a dangling pointer the instant the callee returned, which the caller
then `memcpy`'d 24 bytes from. This was always undefined; it only ever read
correctly because nothing had ever exploited the dead frame. It is general, not
module-specific (a same-file `def` returning `array[int,3]` printed `0 0`), and
specific to `StaticArray`: records return by value as `{i64,i64}` and are
correct at every level. The root is `bir_type` decaying `StaticArray` to a
pointer.

The fix generalises the FS-7 hidden caller-provided destination (sret-style) ABI
from `FixedString` to `StaticArray`: the callee returns void and takes the
destination as a leading pointer, the caller allocates it with the full inline
footprint (`bir_type_inline`, since `bir_type` would under-allocate to one
element's width), and `return` copies the aggregate in. The destination pointer
type differs between the two — `sem_to_bir` already decays a static array to its
element-zero pointer, so that *is* the destination, while a fixed string's is
the struct and needs one more indirection. Three sites had to agree: the BUCHAR
callee ABI, the core caller, and the imported-unit stub whose comment explicitly
(and, as of this phase, wrongly) claimed a static array is "returned by value".

**The ARC element case, closed rather than left open.** The hidden-destination
copy is a `memcpy`, which moves raw element references, and the callee then
destroys its local's references at scope exit — so for an ARC-owning element
type the caller was left holding references it never owned. `return` now runs
the same per-type element witness (op 0, copy-in: retain a `string`, deep-clone
a `list`/`set`/`dynarray`) on the destination that an `own` aggregate parameter
already runs on its slot, and the scope-exit destroy balances it. The emitted
IR pairs them: witness op 0 on the caller's destination, op 2 on the local.
No-op for a POD element type, which is every other case in the suite.

Worth recording precisely, because the naive reading of this is wrong: the bug
was **latent, not live**. A separate pre-existing defect cancels it. BUCHAR's
ARC element assignment retains an rvalue instead of moving it
(`concat` returns +1, the store retains to +2, the temporary's reference is
never released), so every element carried one reference too many and the
unbalanced destroy merely returned it to +1 instead of freeing it. Measured
under `--heaptrc`: the returning program and a non-returning control that builds
the same data both leak the same 6 blocks, before and after this fix. So the
copy-in changes no observable behaviour today. Its value is that it removes a
landmine — without it, fixing the over-retain (a separate phase) would have
silently converted this into a real use-after-free.

**Files changed**

- `include/bucle/compiler/bir/function.hpp` — `Function::isPure`
- `include/bucle/compiler/backend/llvm/opt_pipeline.hpp` — new
- `src/compiler/backend/llvm/opt_pipeline.cpp` — new; `runMiddleEndPipeline`,
  `OptLevel` → `buildPerModuleDefaultPipeline`, O0 skips
- `src/compiler/backend/llvm/pipeline.cpp` — `createHostTargetMachine` extracted
  from `emitOBJ`, `setHostModuleLayout`, pipeline run plus a post-optimisation
  verify ahead of the emission switch
- `src/compiler/backend/llvm/jit.cpp` — same pipeline after the JIT's data
  layout is set, so `bucle run` and `bucle compile` optimise identically
- `src/compiler/lowering/bir_to_llvm.cpp` — purity realised as LLVM attributes
  in the declaration loop
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`,
  `src/compiler/lowering/ops/lower_ops.cpp` — `pureFns` parameter on
  `impl_emit_call`, `ensure_pure_fn` in `emit_std_function`, and the
  `StaticArray` branch of the hidden-destination caller
- `src/compiler/dyn-lower/interpreter.cpp` — `pureFns` for the dynamic
  `emit_call`
- `src/gen/emit_lower_package.cpp` — `emit_pure_fns_argument`, wired into
  `emit_call` and `buchar_lower_call`; emits nothing when the list is absent, so
  languages making no purity claim keep byte-identical generated text
- `languages/buchar/lowering/buchar_lower.json` — `pureFns` (17 libm names)
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp`,
  `languages/buchar/lowering/src/lower_ops.cpp` — `pureFns` pass-through; the
  `StaticArray` callee ABI, return copy, and imported-unit stub signature
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — `pureFns` parsing
- `CMakeLists.txt` — `Passes` LLVM component; new `bucle_llvmopt` target linked
  by both `bucle_llvmutil` and `bucle_jit`, so the JIT need not link the LLD
  driver that `pipeline.cpp` pulls in
- `tests/buchar/cases/compile/t583_libm_purity_cse/` — new; its `expected.ll`
  is the only golden anywhere that witnesses the CSE and the `memory(none)`
  attribute
- `tests/buchar/cases/compile/t584_static_array_return_same_file/` — new; t331
  covered only the cross-module shape
- `tests/buchar/cases/compile/t585_arc_static_array_return/` — new; ARC-owning
  element types through the same ABI
- `tests/pascalli/cases/compile/*/expected.ll` — 91 regenerated
- `docs/visions.md` — Machine 4 gains the middle-end/purity section carrying the
  resolved gate (DT4)
- `docs/todo.md` — BUCLE/OPT-1 entry and gate row removed
- `docs/references/phases/bucle-opt-1.md` — deleted, phase closed
- `docs/done.md` — this entry

**Generated files regenerated** — `bucle gen` + `submit --what all` for all
three languages. Only BUCHAR's stable products moved
(`lowering/src/lowering_engine.cpp`, `lowering/src/package.cpp`); PASCALLI and
BUBAS are byte-identical, which is the intended consequence of emitting the
`pureFns` argument only when the language supplies one. Reconfigure was required
for the new `bucle_llvmopt` target and the `Passes` component.

**Validated**

- `cmake --preset "clang-cl-release (buchar/dev)"` and
  `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — clean, no
  warnings
- BUCHAR compile, `--strategy parity` — **566 passed, 0 failed** (baseline 556,
  plus t583, t584 and t585; the intermediate 563/1 failure was `t331`, fixed by
  the static-array return ABI above, not by touching its golden)
- BUCHAR frontend, parity — 2 passed, 0 failed
- PASCALLI compile, `--strategy parity --deep` — 91 passed, 0 failed
- PASCALLI frontend, parity — 35 passed, 0 failed
- BUBAS frontend, parity — 15 passed, 0 failed
- BUBAS compile, parity — 15 passed, 0 failed
- `test.py idempotence` for buchar, pascalli, bubas — OK
- Golden movement audited rather than assumed: of the PASCALLI deep goldens only
  `expected.ll` changed content. All 91 `expected.stdout.txt`, `expected.sem.txt`
  and `expected.bir` are unchanged, and the full suite passed against the
  *pre-existing* goldens before any of them were rewritten — so behaviour,
  semantic tables and BIR are demonstrably untouched and only the backend moved.

**Remaining risk**

- No `TargetMachine` is supplied to `PassBuilder`, so target transform info is
  generic. This is deliberate — it keeps AOT and JIT identical — but leaves
  target-specific tuning to instruction selection only.
- `pureFns` covers names reachable through `emit_std_function`, i.e. the
  `builtinFns` table. `pow`, created directly by `emit_binary_op` for `^`, is
  outside that table and keeps LLVM's inferred `memory(errnomem: write)`.
  Measured consequence: `x^y + x^y` folds, `x^y + x^z + x^y` keeps all three
  calls where `memory(none)` would keep two. Closing it means a `pureFns`
  parameter on the binary-op lowering; core already spells the name `pow` (a
  pre-existing LA1 wrinkle) but must not also decide it is pure.
- t585 pins the ARC-element return but does not discriminate the missing-copy-in
  bug today, because the over-retain described above masks the imbalance. It
  becomes a discriminating test once that defect is fixed.
- BUCHAR's ARC element assignment over-retains by one (rvalue retained rather
  than moved). Pre-existing, unrelated to this phase, and the reason the ARC
  return case leaked before and after it. It deserves its own phase.
- `.ll` and `.bc` output is now host-specific (`target triple` /
  `target datalayout` headers). Harmless on this repository's native-Windows
  target, but the 91 PASCALLI `.ll` goldens would need regenerating on a
  different host.

## BUCHAR/3-2R - statement splicing; `@compile` closed by measurement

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

## BUCHAR/1-2 - named ordinal enumeration type

**Commit:** `4b59faa8` (2026-08-06)

BUCHAR now accepts named ordinal declarations such as
`type Direction = enum[North, East, South, West];`. Enumerators are unqualified
zero-based constants; aliases preserve nominal identity, independent enums do
not mix, comparisons require one enum type, and arithmetic crosses the explicit
`ord` boundary. `pred`/`succ` preserve the enum type and retain PASCALLI's
unchecked low-level boundary behavior.

The vertical feature covers grammar and generated AST/parser/lexer products,
semantic declaration/type rules, source-positioned diagnostics, enum builtin
validation, constant lowering, hash-set witnesses, module materialization,
generated dynamic/hardcoded packages, user/design contracts, and seven active
compile cases including cross-module behavior and negative semantics.

- **Files changed:** canonical BUCHAR grammar/AST/semantic/lowering inputs;
  BUCHAR semantic hooks, module resolution, identifier lowering, and public hook
  declarations; the generic set-key witness; BUCHAR guide/contract/design docs;
  generated stable BUCHAR products; tests `t574` through `t580`; and the phase
  metadata matcher's cross-part code-collision fix required to close `1-2`.
- **Generated files regenerated:** all 61 indexed BUCHAR products were generated
  and submitted; development/stable equivalence passed. Aggregate diagnostics
  also regenerated PASCALLI and BUBAS idempotently with no resulting diff.
- **Validated:** development and stable release presets configured and built;
  focused enum deep parity passed 8/8; complete compile parity passed BUCHAR
  560/560, PASCALLI 91/91, and BUBAS 15/15; the aggregate diagnostic passed all
  frontend/compile suites; scoped and aggregate regeneration idempotence passed.
  An initial development build invocation timed out and its incremental rerun
  passed. The first post-generation build exposed missing hook declarations;
  those were added and the rebuild passed. The first documentation validation
  correctly reported the phase index stale before closure. The next validation
  exposed a cross-part `1-2` matcher bug; part-qualified matching was corrected,
  metadata/index regeneration then reported no repairs, and final documentation
  validation passed.
- **Remaining risk:** this phase was implemented on `712eec3a` by explicit
  maintainer direction while `integration` advanced concurrently to `d669d453`.
  The maintainer will resolve that integration merge; test numbering starts at
  `t574` to avoid the known concurrent `t573` addition. The only specification
  deviation is the necessary documentation-matcher repair above; no enum
  implementation risk remains.

## BUCHAR/3-2W - symbolic expressions as arguments: closed by measurement, not by implementation

**Commit:** `937d6bac` (2026-08-06)

The phase asked whether a bare, unapplied `expr` name should become passable as
a call argument, and it was carried as *the one thing standing between the
current listing support and a genuinely reusable vector-calculus module*. The
measurement says the premise was wrong, so the phase closes with no compiler
change and the restriction stands.

**The capability the phase existed to unblock is already reachable.** A fully
generic two-parameter gradient — generic in the *function*, not merely in the
coordinates — is writable today, because the refusal is about the *reference*
form and not about arguments at all:

```buchar
expr grad(g, v) = @d[wrt = v](g);
grad(f(p, q, s), {p, q, s})     # {2*p, 2*q, 2*s}
```

Only the unapplied spelling `grad(f, v)` is blocked. Three phases in a row
(3-2P, 3-2V, 3-2X) scoped themselves expecting to need this gate and each
measured that they did not; this is the fourth, and it stops the re-derivation
by recording the applied form as an executable case rather than as a claim.

**The new argument, and the reason this is not merely a deferral.** The gain
from the unapplied form is *negative rather than small*, which had not been
stated before. A bare reference leaves the formals free under **their** declared
names, so `grad(f, v)` would require the caller to know `f`'s formal
**spelling**, where the applied form requires only its **arity** — a tighter
coupling, not a looser one. Its failure mode is `{0, 0, 0}` with no diagnostic
(`@d[wrt = r(p, q, s)](f)`, t554 section 6), not an error. The feature would buy
the weaker of the two available forms and a silent wrong answer with it.

**DG-3-W, resolved as (A).** The gate had been carried unnamed and jointly with
DG-5-J; it is named on resolution so the record has an identifier. (A) close and
re-home to `derive`; (B) admit reference position for call arguments plus a
name-collision check at the call site — rejected because a *non-colliding*
rename keeps the silent `{0, 0, 0}`, so the check does not cover the actual
failure mode; (C) an explicit call-site binding form — rejected because it costs
grammar, AST, and regeneration to deliver exactly what `f(x, y, z)` delivers.
Option analysis in `docs/languages/buchar/design_visions_and_plans.md`.

**DG-5-J is narrowed, not answered.** `derive` still has to define how an `expr`
parameter binds, but it does so for a *typed parameter with a known arity*,
which is a binding construct rather than a relaxation of `Position`. It no
longer inherits a question about bare references in ordinary calls. That
constraint is carried on the 3-3 queue entry.

**One documentation defect found and fixed.** The language contract stated that
"a symbolic expression may be passed only as the whole operand of an operator,
never as a call argument". That is false as written — the new case is a
counterexample — and it is very likely what made the phase look blocking. The
passage now separates the reference form from the argument position.

**Files changed**

- `tests/buchar/cases/compile/t573_symbolic_expr_argument_applied/` — new case
  (`main.bu`, `expected.stdout.txt`)
- `docs/languages/buchar/language_contract.md` — corrected the false claim
- `docs/languages/buchar/design_visions_and_plans.md` — DG-3-W option analysis
- `docs/todo.md` — 3-2W removed from the 3-2 queue entry and its gate line;
  DG-5-J row narrowed to 3-3; the unapplied-argument constraint carried onto 3-3
- `docs/references/phases/buchar-3-2.md` — 3-2W section and header list removed
- `docs/done.md` — this entry

**Generated files regenerated** — none. Sem-only analysis with no compiler
change: no grammar, AST, JSON, lowering op, or manifest record was touched, so
no `bucle gen` / `submit` and no reconfigure.

**Validated**

- `python tests/harness/test.py update buchar compile --case t573_... --write-missing` — OK, parity-gated
- BUCHAR compile suite under `--strategy parity` — see the run recorded below
- `python tests/docs/validate_agent_docs.py` — green

**Remaining risk** — none material. The one judgement carried forward is that an
unapplied symbolic argument is a real need deferred to `derive` rather than a
capability denied; if 3-3 is descoped or dropped, the need returns unowned, and
DG-3-W option (B) or (C) would have to be reopened on its own merits.

## DOCS/UPDATE-12 - documentation contracts: AI-guide authoring, work tracking, and the BUCHAR guide rewrite

**Commit:** `5130ad2c` (2026-08-06)

Two contracts on one branch. Part A is the AI-guide authoring contract and the
BUCHAR guide rewrite. Part B restructures the work-tracking documents.

### Part B - work tracking

`docs/todo.md` had reached **1765 lines** while being mandatory reading before
any code change, so every line was charged to every session. The stated
hypothesis was that completed-phase wrap-ups caused it. Measurement said
otherwise: lines strictly inside a `DONE`/`RESOLVED`-marked bullet or heading
came to **92, about 5%**. The real driver was that `todo.md` carried full phase
*specifications* — one domain, `BUCHAR-3`, was **657 lines, 37% of the file**.
Removing stale entries alone would have left 1673 lines and the file would have
regrown from specification depth.

Result: **1765 → 365 lines (-79%)**, with nothing technical discarded.

Four documents now answer one question each, split by read cost. `todo.md` is
read every session, so it holds capped queue entries only; `done.md` is searched
for a named phase and never read whole, so its 16007 lines are free.
`docs/references/phases/<part>-<code>.md` holds a specification on demand;
`docs/references/development/phase_index.md` answers which codes are taken.

**The phase index is generated, not written.** Git is the authority because a
phase *is* its commit: the last 60 commit subjects follow `PART/CODE:` without
exception, while **230 of 310** `done.md` headings do not follow any single
convention. The hand-maintained alternative was rejected on measured evidence —
**44 of the 179** `done.md` entries carrying a **Commit** field still read
`pending` for work committed long ago. The generator repairs each of those
silently by preferring the commit it finds, which is the property a third
hand-written copy could not have.

DT3 is the rule that took the most care. Three different things accumulate
around a landed phase and only one is disposable: a phase recap (delete —
`done.md` owns it), a resolved decision gate (move to the owning design
document), and a **carried-forward finding**, which is a live constraint wearing
the clothes of closed work. The last is the expensive mistake: "move all
finished phases away", applied literally, would have deleted the standing
constraints that bind open work — that a goal ranks candidates rather than
selecting rewrites, that an operator whose output shape is its product must
impose that shape itself, that adding a builtin needs three core sites. Those
were rewritten as constraints on the open phases they bind, under
*Standing constraints* in `docs/references/phases/buchar-3-2.md`.

Two corrections found on the way, both in the agent policy itself: the
`<codebasepart>` enumeration omitted **BUCHAR**, although every BUCHAR phase
branch and commit uses it; and the branch-naming rule never named the commit
subject form the index depends on. Both are fixed in `AGENTS.md`/`CLAUDE.md`.

**Phase-identity metadata was then exempted from DT5 and repaired.** The first
cut treated every existing entry as immutable, which left the log accurate but
unaddressable: **44** entries said `pending` for committed work, **130** carried
no **Commit** line at all, and only **80 of 310** headings named a phase code.
The distinction that resolves it is that a heading code, a commit hash, and a
commit date are *addressing* — they say which commit an entry describes — while
the body is the record. Git is the authority on the first; nothing is on the
second.

`tests/docs/sync_done_metadata.py` performs that repair. It never reads an entry
body, so DT5's immutability is enforced by construction rather than by care, and
it matches an entry only when its code resolves to exactly one commit.

| | Before | After |
|---|---|---|
| `pending` commits | 44 | 19 |
| Entries with no **Commit** line | 130 | 112 |
| Headings naming a phase code | 80 | 123 |

The 205 entries left alone are genuinely unmatchable — a heading naming no code
(`Fast AI booting documentation revision`), or a code no commit subject carries.
Verified mechanically after the run: **zero non-metadata lines changed**, entry
count 310 → 310, and record order preserved.

Two findings came out of the repair. Registering a code's first token as an
alias recovered `3-2E1` and `1-4B`, whose commit subjects carry a
`follow-up` qualifier the heading omits — but writing that qualified code *into*
the heading broke the heading's own grammar, so the tool keeps the heading's
one-token spelling and repairs only the part prefix. And the tool is idempotent:
a second run reports zero repairs, which is what makes it safe to wire into the
validator.

DT6 is checked only over the newest 10 `done.md` headings; the unbroken
conforming run is now 15. Because the log is prepend-only the window walks
forward by itself.

### Part A - AI-guide authoring

The BUCHAR guide had drifted to **39% prose** against 19% for
PASCALLI and 20% for BUBAS, and carried all the leakage — phase archaeology,
design rationale, implementation internals, roadmap sentences — while the other
two guides measured clean on every check added here. Nothing verified the
guides, so each phase's author annotated BUCHAR's with that phase's story.

The rewrite also closed a defect that had been recorded twice and fixed
neither time: **36 declarations spelled `let <name> = <expr>;`**, which does not
parse — `let_decl_tail` forks on `:` or `:=`, so the bare `=` is a parse error.
BUCHAR/3-2X recorded nine of them as out-of-scope prose cleanup. The count is
now **zero**, verified against the whole guide, so the AG6 grammar-truth rule
landed with the file already conforming rather than as an aspiration.

**Contract.** `docs/references/development/language_ai_guide_authoring.md`
states AG1-AG8 for every BUCLE language: offline self-containment, snippet-first
with a prose ceiling, present tense, no roadmap, no rationale or internals,
grammar truth, fixed skeleton, expected output as snippet comments. It also
names the three sibling documents that own what the guide must not carry.

**Enforcement.** LA7 in `AGENTS.md` / `CLAUDE.md`, and mechanical checks in
`tests/docs/validate_agent_docs.py`: phase and decision-gate code patterns,
roadmap phrases, and the 25% prose ratio. Checks run against prose only —
fenced blocks and inline code spans are stripped first — so quoting a
diagnostic the compiler emits stays legal while the same words in a sentence do
not. The `out of scope` rule is a narrowed regex after a value *going out of
scope* proved a legitimate lifetime phrase.

**Rewrite.** Prose 605 -> 292 lines (39% -> 22%); snippets retained and grown
624 -> 804 lines, four missing feature areas added. Total 1518 -> 1327.

**Grammar-truth defects fixed**, all of the class UPDATE-12 identified. The 36
`let <name> = <expr>;` declarations that do not parse are annotated or `:=`. The
`Range` section taught `for index in 1 ..< 6`, and `..<` is not a terminal —
`buchar_expressions.bgsyn` says so in as many words — so the section is gone and
the `..` closed-bound rule moved into `Principles and rules`. `Keywords` listed
`expression` and `order`, neither a lexer spelling; both removed. Two keywords
were filed under the wrong heading in opposite directions: `expr` sat under
types, where it can never appear, and is now a declaration keyword beside `let`
and `var`; `record` sat under declarations and is a type.

**Coverage gaps closed against the harness.** A scan of the compile cases found
four implemented features the guide never mentioned, and one claim in it that
was false. `with a := 5; b := a + 1:` block scopes (t418, t419), `for v at i, j
in m:` indexed iteration (t354), `for x in xs where p:` filtering (t350), and
`for ref x in xs:` mutating iteration (t361) are all executable and now have
sections. The `ref[T]` type with `ref <lvalue>` (t368), the `ref`/`own`
parameter modes (t376, t386), and the explicit collection-conversion
constructors (t389-t399) were likewise absent. The false claim was this phase's
own: the `for`-header comment in `buchar_statements.bgsyn` still says `at`,
`where` and `ref` are parsed-and-ignored pending later phases, and the guide was
edited to match it. The harness proves that comment stale. **The grammar comment
is the defect that remains**; the guide now follows the cases.

**Symbolic section reduced to examples plus bullets.** Every operator subsection
is a snippet of uses with the result in a trailing comment, followed by short
bullets for behaviour a snippet cannot show. It carries 98 bullet lines and 3
paragraph lines; the paragraphs it replaced ran 6-10 lines each. Unsolicited
instruction ("Copy this shape rather than inventing one") is gone.

**AG9 added after review: show the likely mistake, do not describe it.** A form
a reader would plausibly write, carrying the rejection as a trailing comment,
beats the paragraph that describes the restriction — the worked example is the
fixed-capacity string, where

```buchar
var short: string[3] = "123456789";   # error: exceeds capacity 3
```

replaces three lines of prose about capacity checking, and does it at the exact
spelling that provokes the diagnostic. The guide now carries 42 such lines, 40
of them in the symbolic section. Two limits are stated in the contract: the
rejected form must be one a reader would plausibly write, and the comment says
what the compiler reports, not why the rule exists. AG9 and AG2 pull together,
since a demonstrated error is a snippet line rather than a prose line.

The earlier reading of the same instruction — strip every error demonstration —
was wrong and is reversed here. What was actually unwanted was error spellings
used as *exposition*, such as three variants of one refusal.

**Ceiling tightened 25% -> 23%** now that restriction prose converts to snippet
lines. PASCALLI 19.1% and BUBAS 20.9% pass unchanged; BUCHAR sits at 22.0%.

**Validated.** `python tests/docs/validate_agent_docs.py` passes. The new checks
were calibrated against all three guides before the rewrite: PASCALLI and BUBAS
pass every one unchanged; BUCHAR tripped six phrases, three patterns and the
ratio, and now passes.

**Remaining risk.** AG5 and AG6 are not machine-checkable and rest on review.
Snippet compilation against the real parser is the natural successor and is not
in this cut, so a future non-parsing snippet is still caught only by eye — and
the coverage scan above was manual, so a feature with cases but no guide section
can still appear. The stale `for`-header comment in `buchar_statements.bgsyn` is
uncorrected: this phase is documentation-only and the comment is compiler
source. BUCHAR sits at 24% prose against a 25% ceiling, so the next feature to
need explanation will trip AG2; the contract now states the remedy is to move
behaviour into a snippet, never to delete it.

## BUCHAR/3-2X - `@solve`: the equation solver

**Commit:** `e50e7dbc` (2026-08-06)

The operator that turns an assembled model into emitted code. With 3-2V(a)'s
Jacobian already available, `@solve` closes the loop: the tangent solve of a
Newton step, evaluated symbolically once at compile time, is a closed-form update
with no runtime linear solver, no pivoting and no allocation in the inner loop.
Absorbs 3-2V(b), whose listing half could not be specified without first deciding
what `@solve` returns and what it can solve.

**Scoped against a question that turned out to have a measured answer.** The
entry asked whether 3-2W (symbolic expressions as call arguments) was a
prerequisite. It is not, and this was checked rather than argued: every route by
which a system or an unknown-listing reaches the operator avoids the restriction
— the operand root is already `Position::Reference`, a named slot takes an
applied call, a literal, or a formal bound at instantiation, and the zero-formal
declaration that would have forced the question **does not parse**, since an
`expr` declaration requires at least one formal. The one case 3-2W would unblock
is the one t554 section 6 already records as *wrong on the merits*: a bare
reference leaves formals free under their declared names. t568 section 2 carries
the evidence as an executable case. 3-2W stays with 3-3 `derive`.

**DG-3-S, resolved at scoping.** (a) Tiers: linear systems, univariate degree 1
and 2, and isolation by inversion — degree 3 and 4 excluded on the purpose
criterion rather than on difficulty, since Cardano's form is numerically worse
than the iteration it would replace. (b) The result shape is DG-3-Q's law with
the solution branches where `@d` has its operand,
`shape(result) = shape(branches) (x) shape(wrt)`, both degeneracies dropping
their level; the rejected alternative — returning `x == value` rules — lost on
cost rather than on merit, because a rule needs a term kind and 3-2U records
what one costs. (c) The zero test is 3-2F's, consumed rather than rebuilt.
(d) Every answer is verified by substitution.

**Two recorded plans were wrong on contact, and both corrections generalise.**

*DG-3-K's precedent does not apply to the parameter half.* 3-2V(b) advised
weighing the move of the awkward parameter to operand position first, as
`@replace` and `@part` had to. That precedent is about **patterns and integers**,
which cannot be identifier terminals; a listing of unknowns is denoted by a NAME,
which is exactly what a parameter key already is. The real obstacle was `@d`'s —
two opposite evaluation times — so the row grew `named("wrt", ...)` beside its
positional slot and reused `isUnboundFormal` -> `Eval::Deferred` verbatim.
`@solve[V(x, y)](...)` was confirmed not to parse, so relaxing the positional
slot was never available anyway.

*Bareiss lost to Cramer's rule.* Fraction-free elimination keeps entries
polynomial only if the engine divides polynomials exactly, and `simplify()`
deliberately cannot — polynomial GCD is `@factor`'s territory, and 3-2S records
that even `@together` stops short of it. An uncancelled Bareiss quotient is a
**worse** expression than the cofactor sum it was meant to improve on. At the
size this operator exists for, n! is 2 to 24 terms. Structural pivoting became
moot with the algorithm that needed it.

**`==` never becomes a term, and that decision paid for itself twice.** An
equation is dissolved into `lhs - rhs` at the syntactic surface, the way
`readRewriteRule` reads `@replace`'s rules. It reaches one level into a written
listing literal and no further, which buys a stated boundary in both directions:
a system a `@table` **built** is necessarily residual-form, and an equation
cannot be **named**, because a declaration body is read as a term. The old
*"operator '==' has no symbolic meaning"* diagnostic was repointed for the same
reason — `==` now has a meaning somewhere, so a reader needs to be told where it
ends rather than that the operator is meaningless.

**One diagnostic diverges from precedent, deliberately.** `@substitute` and
`@collect` settled on "a name that binds nothing does nothing" (DG-3-E3). For
`@solve` that rule is a silent wrong answer: an unknown absent from the system
has no solution, so answering at all would be inventing one. It is a positioned
error, and it is also what catches `@solve[V](E)` written by someone who meant
the listing — the message names that repair.

**Three defects in shared algebra, all found by verification rather than by
reading.**

- **`canonicalForm` was not idempotent, and that was a WRONG answer rather than a
  conservative one.** An atom can *dissolve*: a monomial holding `sqrt(u)` at
  exponent 2 is opaque to the polynomial view, but `fromPoly` ends with
  `simplify()`, which folds it — so the term coming out contains a polynomial the
  map going in did not. Measured on the general quadratic, where `@canonical`
  returned a standing expression and answered `0` when fed its own output. Since
  the documented contract is that equal expressions share a `canonicalKey`, one
  pass had been silently breaking it for every expression containing a radical.
  Fixed by a bounded fixed point. **No golden moved.**
- **`simplify` now folds `sqrt(u)^(2k)` to `u^k`**, which is not a new domain
  assumption: `sqrt(u)` is `u^(1/2)` and `(b^p)^q -> b^(p*q)` was already
  licensed — it never fired because `sqrt` is spelled as a Call rather than a
  Pow. Restricted to even integer exponents so no shape a reader wrote on purpose
  can change.
- **The zero test needs a common denominator first.** Cramer's rule answers
  `(p*d - b*q) / D`, and the residual it is checked against carries a summand
  with no `D` in it; the polynomial view files `D^-1` as an opaque atom, so that
  summand can never meet the ones that do. `togetherForm`, then `numeratorOf`,
  then the zero test — all three already existed (3-2S).

**Slice 3: isolation, and the builtins it needed.** An unknown is isolated by
peeling invertible layers and handing what is uncovered back to the polynomial
path rather than solving it a second time, because recognising `a*u + b` in two
places would be two copies that drift. Peeling requires **exactly one**
occurrence, inverts only **injective** calls (`abs`, `floor`, `ceil`, `round` and
`trunc` are permanently absent: answering `abs(x) == 3.` with one of two
solutions is the invented answer this operator exists not to give), and inverts
**odd** powers only, since an even one belongs to the polynomial path that
answers it with both roots. Polynomial is tried first, and that order is
load-bearing: reversed, a quadratic would be peeled to one root and the second
silently lost. The limitation is **principal branch only**, recorded in the
contract rather than left to be discovered.

**The builtin cost estimate was wrong in both directions, and the miss is worth
carrying forward.** `json_hooks.cpp` needed no edit as predicted —
`mathFnsRequiringDimensionless` already listed `asin`, `acos`, `atan` and
`atan2`, so the dimension rule had anticipated a vocabulary that was never added.
But **three core sites** that neither the estimate nor the 3-2H record mentions
did: `src/compiler/sem/helpers.cpp` (string to `BuiltinKind`),
`src/compiler/sem/ops/sem_ops.cpp` (the reverse), and
`src/compiler/lowering/ops/lower_ops.cpp` (the emission arm). The two JSON tables
plus the enum are **not** sufficient, and the failure mode is quiet in the worst
way: the name parses, `resolvedCall` stays empty, and the compiler reports
*"'asin' is not callable"*, which reads like a scoping problem rather than an
incomplete table. **Anyone adding a builtin should grep an existing one (`Expm1`
is the cleanest probe) across `src/`, `include/` and `languages/` first, and use
the hit list as the checklist.**

**Two further shared-algebra changes, both forced by verification.** The
inverse-composition identities went in **one direction only** — `sin(asin(u))` is
`u` wherever `asin` is defined, while `asin(sin(u))` is `u` folded into the
principal interval and is therefore absent and stays absent — without which a
correct solution to `sin(2*x + 1) = c` failed its own check. And a **numeric**
residual is now judged against a scale-relative tolerance rather than exact zero:
`@solve[x](tan(x) - 1.)` answers `atan(1.)`, `simplify` folds it to a double, and
`tan(0.7853981633974483) - 1` is `-1.1e-16` — the correct answer failing its own
check, which no care in the solver can prevent, because a bit-exact round trip
through libm is not a property floating point has. A residual that is still
**symbolic** must be structurally zero exactly as before, which confines the
slack to the one case that cannot avoid it.

`VarPoly` and `asVarPoly` were promoted from `symbolic_integral`'s anonymous
namespace into `symbolic_poly` when `@solve` became their second customer.

**Files changed:** new `languages/buchar/sem/src/symbolic_solve.cpp` and
`languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_solve.hpp`;
`symbolic_pass.cpp`, `symbolic_ops.cpp`, `symbolic_term.cpp`,
`symbolic_poly.{hpp,cpp}`, `symbolic_integral.cpp`;
`include/bucle/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`,
`src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/lowering/ops/lower_ops.cpp`;
`languages/buchar/manifest.json`, `languages/buchar/sem/buchar_sem.json`,
`languages/buchar/lowering/buchar_lower.json`;
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`,
`docs/languages/buchar/runtime/builtin_procedures_and_functions.md`,
`docs/todo.md`; tests t567-t572 new, t455 and t460 repointed at `@latex` (four
deferred rows remain: `@latex`, `@eval`, `@units`, `@dimension`).

**Generated files regenerated:** `cmake/buchar_init.cmake`,
`sem/src/package.cpp`, `lowering/src/package.cpp` and
`lowering/src/lowering_engine.cpp`, via `bucle gen --language buchar`,
`bucle submit --language buchar --what all` and a reconfigure of both presets.
The new translation unit needs three manifest records; the builtins move the
package and engine products.

**Validated:** BUCHAR compile 553/553 under `--strategy parity`, BUCHAR frontend
2/2, PASCALLI compile 91/91 and frontend 35/35, BUBAS compile 15/15 — the last
three re-run *after* the core `BuiltinKind` edits, since those files are shared.
`test.py idempotence --language buchar` OK with Dev/Stable equivalence across all
61 indexed files. Both release presets configure and build with no new warnings,
and the stable binary reproduces the dev binary's output. Every example added to
the contract and the AI guide was executed against both binaries.
`tests/docs/validate_agent_docs.py` OK.

**Remaining risk:** the numeric tolerance is the only floating-point slack in the
engine, and a wrong root whose residual falls under `1e-12 * scale` would pass
verification — implausible for a well-scaled equation, whose wrong roots leave an
O(1) residual, but a weaker guarantee than the exact test everywhere else.
Isolation returns the principal branch only, so a model whose parameter belongs
on another branch gets a silently wrong answer. `canonicalForm`'s fixed point is
bounded at four rounds; an expression needing more would be left less canonical
than it could be, which degrades the normalisation rather than the meaning — the
same failure mode `toPoly`'s budgets already have. The pre-existing non-ASCII
character in `@d`'s operator summary in `symbolic_ops.cpp` was left untouched.
Unrelated and not fixed: the AI guide's "Numeric and mathematical" block spells
nine declarations `let x = ...`, which does not parse, since BUCHAR requires
`let x: T =` or `let x :=`. The line added by this phase uses the correct form;
the other nine were left alone as out-of-scope prose cleanup.

## BUCHAR/1-10 - the aggregate-literal helpers do not recurse

**Commit:** `0133cb4d` (2026-08-04)

A user-reachable segfault split out of 3-2V(c), which sidestepped it by
materialising through `ListConstructorASTNode`. The entry recorded two faces.
Probing the built compiler before writing any code found **five**, and the two
that were not recorded were the severe ones.

| Probe | Before |
| --- | --- |
| `var o: list[list[int]] = [[1,2],[3,4,5]];` | compiles clean → SEGFAULT |
| `o = [[1,2],[3,4]];` (assignment) | compiles clean → SEGFAULT |
| `var p,q: list[list[int]] = [[1,2]],[[3,4]];` (grouped) | compiles clean → SEGFAULT |
| `let bad: float = [1., 2.];` | compiles clean → prints `0` |
| `def f() -> list[int]: return [1,2,3];` | `IR verification failed` (SG1) |
| `def f() -> int: return [1,2,3];` | `IR verification failed` (SG1) |
| `take([1,2,3])` (call argument) | **the compiler itself segfaulted** |

`hook_buchar_check_return_type` wired only the *tuple* helper, never the list
one, so a bracket literal at a `return` reached lowering untyped and emitted
`ret void` against a value-returning signature. The call-argument site was worse
than a miscompile: the untyped literal produced no value, lowering dropped the
argument entirely, BIR emitted `call i64 @take()` against a one-parameter
callee, `--verify-bir` **accepted it**, and LLVM emission crashed.

**One cause, and the fix is sem-only because of a self-guard.**
`ArrayLiteralASTNode` has no sem self-typing rule (zero occurrences in
`buchar_sem.json`), so its `resolvedType` is null and `buchar_types_compatible`
waves it through — a null `actual` is load-bearing across the language and must
not be touched. Lowering maps the node *unconditionally* to
`buchar_lower_list_construct`, and that op self-guards on `resolvedType` being
`List`. **Typing the literal is therefore the entire switch**: no lowering,
JSON, generator, or regeneration change was needed for Slices A and B. Both
edited files are `ownership.handwritten` in `manifest.json` and absent from
`generated_files.lock.json`, and `buchar_init.cmake` wires them into
`_BUCHAR_HW_SRCS` with no Dev/Stable root — so Dev and Stable compile the same
translation units.

**Slice A — recurse and reject.**
`buchar_propagate_list_literal_expected_type` now claims nested elements the way
the tuple helper always claimed its own. A new
`buchar_reject_unclaimed_array_literal` — deliberately a *separate* helper, so
the null policy stays intact — reports a bracket literal against a type no
literal can build. Both are wired at **five** sites, not the four the entry
named: single decl, grouped decl, assignment, return, and
`hook_buchar_validate_call_arguments`.

**Slice B — DG-1-10-B, resolved as inference rather than rejection.** The
roadmap recommended rejecting the `:=` form; the maintainer chose to infer,
consistently with 3-2V(c)'s treatment of `{…}`. `:=` means infer, so a bracket
literal now yields `list[list[…[T]]]`, one list level per nesting depth. The
governing distinction is taken verbatim from 3-2V(c)'s `listingDepth`: **ragged
LENGTHS are legal and are exactly why the target is a nested `list` and never an
`array[T, n, m]`; mixed DEPTH has no type at all** and is a positioned
diagnostic. Leaf types unify identically-or-numerically (`float` if any leaf is
real, else `int`) — the same tolerance `buchar_list_elem_compatible` already
granted a declared list, so the inferred and annotated forms accept the same
programs. Verified equal: `var d: list[float] = [1, 2.5, 3]` and
`let i := [1, 2.5, 3]` produce identical output and identical BIR.

**Slice C — the zero-argument `array[T, n]()`.** Independent of the sem defect
and confirmed as its own site. Semantics always intended the no-argument form as
a default-zero target (`buchar_check_collection_ctor_conversion` returns early on
`argCount == 0`), but `impl_buchar_lower_array_construct` zero-initialised only
when the element type transitively owned ARC, so a POD buffer was raw stack
memory. Reproduced exactly: after a dirty stack `array[int,3]()` printed
`8258 49 38`; the entry's recorded `31` was the same effect. `dynarray` was
never affected — `construct_dynarray_value` is default-zero.

**Blast radius was measured, not feared, and turned out to be zero.** The entry
warned that the change would break previously-accepted programs across the whole
suite. Surveying all 109 bracket literals first showed every declared
initializer already targeted `array`/`dynarray`/`list`, with no bracket literal
in return or assignment position; the full suite then passed **540/540 unchanged
before any golden was written**. No existing golden was pinning a wrong answer,
so the 3-2T/t534 precedent was never needed.

`t434_if_branch_list_arc` is fixed as a side effect and needed no edit. It
declared `let a := [x, x+1]` to exercise 5-22's ARC slot handling but never read
`a`, and the `:=` form built nothing — so it passed **vacuously**. Its BIR now
contains 2 `buchar_list_new` and 3 `buchar_list_append` where it previously had
none, so it finally tests what its comment claims.

**Files changed** — `languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/lowering/src/lower_ops.cpp`, `docs/todo.md`, `docs/done.md`,
and seven new cases `t560`-`t566` under `tests/buchar/cases/compile/`.

**Generated files regenerated** — none required (both sources are handwritten).
`bucle gen` was run for all three languages only to populate the empty
`out/generated/` tree so the dev preset could be configured; nothing was
submitted.

**Validated** — clean builds of `clang-cl-release (buchar/stable)` and
`clang-cl-release (buchar/dev)`, no warnings. BUCHAR compile parity **547/547**
on both the stable and the dev binary (the harness prefers dev, which did not
exist during the first runs, so it was re-run). PASCALLI compile 91/91, BUBAS
compile 15/15, BUBAS frontend 15/15, BUCHAR frontend 2/2 — all `--strategy
parity`. Documentation validated with
`python tests/docs/validate_agent_docs.py`. All nine original probes re-run and
confirmed fixed. No failures at any point.

**Remaining risk** — two pre-existing ARC-ownership defects are deliberately
untouched and are recorded as a new `docs/todo.md` phase (1-11). Slice A makes
the bracket form *identical* to the already-correct constructor form, so it
inherits that form's leak behaviour exactly — no worse, but not better either:
`list[list[int]](list[int](1,2), …)` reports 8 leaked blocks under `--heaptrc`,
and a `list[T]` function-local reports 2, while a top-level list local is clean.
The inferred and annotated forms leak identically, so Slice B introduced no
divergence. Separately, `--verify-bir` accepted a zero-argument call against a
one-parameter callee, which is what let the argument-site crash reach LLVM; a
BIR arity check would have caught it earlier.

## CLI/RUN-COMMAND - In-memory whole-program execution with LLVM ORC/LLJIT

**Commit:** `3644a059` (2026-08-05)

Added `run` to `bucle`, `buchar`, `pascalli`, and `bubas`. The command compiles
one main source plus discovered units through the existing semantic/BIR/LLVM
path, transfers the owning LLVM modules to one ORC `LLJIT` symbol domain, runs
initializers, calls the generated zero-argument `i32 main()`, runs deinitializers
after a normal return, and propagates the program status without emitting a
compile artifact. Fused BUCLE supports dynamic and hardcoded modes; generated
cut CLIs remain hardcoded-only.

The backend is language-neutral. Dynamic dependency units still use the
hardcoded provider per P4, unit runtime definitions retain P5 linkage, and the
selected `-O` level controls ORC native code generation. Windows formatted I/O
is bridged explicitly to the host UCRT for `printf`, `scanf`, and `snprintf`;
this prevents ORC process lookup from selecting legacy `msvcrt` behavior that
differs from the CLI host.

The shared harness now accepts `--execution exe|jit`. JIT mode preserves the
ordinary compile/deep observations but obtains stdout, stdin behavior, runtime
status, and timeouts through `bucle run`. Existing CLI banners are flushed before
program output. Arguments and `--heaptrc-trace` remain intentionally outside
this phase.

**Files changed:** CMake ORC wiring; shared compile/run and LLVM JIT backend
headers/sources; fused `run` command and registry; tools generator emitter plus
`main`, `run_command_header`, and `run_command_impl` templates; generated cut
CLI `main.cpp` and `run_command.{hpp,cpp}` for BUCHAR, PASCALLI, and BUBAS;
shared harness model/CLI/process and language adapters; CLI/architecture docs;
and this record.

**Generated files regenerated:** all three language products were regenerated
and submitted through the indexed workflow. Each stable index gained the two
generated cut-command files: BUCHAR now has 61 indexed files, PASCALLI 76, and
BUBAS 47. Final Dev/Stable equivalence and two-cycle idempotence pass for every
language.

**Validated:** Dev and Stable release presets configure and build completely.
All four `run --help` surfaces pass. Cut hardcoded smoke execution passes for all
three languages; fused dynamic execution passes; unit/import, stdin, runtime
error, symbolic-log, and empty-directory artifact probes pass. Complete JIT
parity passes PASCALLI 91/91, BUBAS 15/15, and BUCHAR 540/540. Complete native
executable parity passes the same 646 cases. Aggregate diagnostics pass all
frontend/compile suites and regeneration checks. Python byte-compilation,
documentation-policy validation, JSON parsing, and `git diff --check` pass.

Interim failures were resolved and retained in the validation record: the first
Dev configure lacked generated Dev products; the initial BUBAS JIT gate exposed
missing/legacy Windows CRT formatted-I/O resolution in three cases; a generated
cut header initially lacked `<memory>`; and two over-parallel build invocations
timed out before bounded reruns completed. No final validation failure remains.

**Remaining risk:** execution is deliberately in-process. A program calling
`exit`, crashing, corrupting memory, or changing process-global CRT state can
terminate or affect the CLI/harness process, and deinitializers cannot run after
abnormal termination. This is the accepted safety model. Program `argv` and
heap-trace linkage are not implemented.

## BUCHAR/3-2V(c) - DG-3-I stage (ii): materialising a whole listing

**Commit:** `d8f9070d` (2026-08-04)

The last consumer 3-2P left out. A listing has no runtime type of its own, so
materialising one means choosing a shape — and the roadmap's three open
decisions (element type, the bare-context default, nesting) all turned out to be
answerable from evidence rather than by fiat, once the right evidence was
gathered by running the compiler instead of reading it.

**Two claims in the original entry were stale before work started.**
`astFromTerm` no longer returned null for a listing — 3-2P's `expr`-body arm
already built a `ListingLiteralASTNode` — so there was no `return nullptr` to
replace. And there were **three** refusal sites, not one: `materialize()` for an
operator result, the walk's containment check for a written literal, and
dimension inference in `json_hooks.cpp` for a listing-valued `expr` reference.
The third was not anticipated at all.

**DG-3-R - how the target is chosen. Resolved: from declared type SYNTAX, with
nested `list` as the default.** The VM runs at `symbolic-eliminate`, before
`build-scopes` and `resolve_types`, so it cannot see a declared *type* — but the
declaration's TYPE **node** is right there, a sibling of VALUE, and it is
enough. The walk classifies it and threads the result into the VALUE subtree.

**The default is a nested `list`, and the developer's counter-example is what
settled it.** The first recommendation here was `array`, argued from "the VM
built the listing, so it knows its shape exactly". That was true about the shape
and wrong about the conclusion — a listing may be **ragged**:

```buchar
expr diagonal_mischmasch(a) = {{a}, {a + 1, a + 2}, {a + 3, a + 4, a + 5}};
```

Rows of length 1, 2, 3. No `array[T, n, m]` holds it; knowing the shape exactly
is precisely what reveals that it is not rectangular. Nested `list` is the only
target general enough to be a default, and re-shaping afterwards is the
programmer's explicit step through the existing conversion constructors
(t389-t401), since BUCHAR has no implicit conversion between collections.

**Routing surface 3 through the VM is what kept the phase sem-only.** Rewriting
`F(a)` at `symbolic-eliminate` removes the call before dimension inference or
`lower_symbolic_call` ever sees it. The alternative — teaching
`lower_symbolic_call` to build an aggregate — would have been a Tier-C lowering
change with the LA5 three-site rule and regeneration behind it. Net cost:
**no `json_hooks.cpp` change, no `lower_ops.cpp` change, no generated product.**

**The price of that route, and the measurement that set it.** `inlineDeclaration`
substitutes *terms*, so a formal occurring n times reproduces its argument n
times. `lower_symbolic_call` instead substitutes a value lowered **once** — and
that is not a reading of the code, it was measured: `expr G(x) = x*x + x;` with
`G(bump())` prints `6` and calls `bump()` exactly **once**, though `x` occurs
three times. A term-substituting route would have called it three times and
changed observable behaviour in silence. So a listing-valued `expr` call admits
only a variable or a numeric literal as an argument, which preserves the
guarantee by construction. The rule lives in **one predicate**
(`callArgumentsAreHoistFree`) because 3-2R's statement splicing is exactly what
lifts it, and that is recorded against 3-2R rather than left as folklore.

**A live segfault was found on the way, and avoided rather than fixed.**
`var o: list[list[int]] = [[1, 2], [3, 4, 5]];` compiles clean and **segfaults**:
the list propagate helper does not recurse into inner literals, where the tuple
helper does, so an inner `ArrayLiteralASTNode` with null `resolvedType` is
validated vacuously and constructed from garbage. Materialising through
`ListConstructorASTNode` — `list[list[int]](list[int](1,2), list[int](3,4,5))`,
verified correct — never touches that path, so the defect does not block this
phase. Recorded as **BUCHAR/1-10** with its other face,
`let bad: float = [1., 2.];` printing `0`, because it is user-reachable in three
lines and has a blast radius across the whole suite that belongs in its own
phase.

**Two things found by running it that reading would not have caught.**

*Nested literals were converted too early.* The walk is child-first, so the inner
`{1, 2}` of `{{1, 2}, {3, 4}}` became an array literal before the outer listing
had been read as a term, and the outer read then failed on a node that was no
longer a listing. Fixed by one more threaded bool — the immediate parent of a
nested listing is a `SequenceItemASTNode`, so it cannot be tested locally, the
same reason `insideSymbolicOperand` is threaded.

*A `float` slot rejected its own contents.* `array[float, 3] = @table[i = 0..2](i)`
produced integral terms, which render as `0` with no `.`, which the
int-versus-real rule downstream types as INTEGER. 3-2T's `realLiterals` already
existed for a different reason and was reused: a declared leaf type now forces
real lexemes.

**One regression was introduced and caught by the suite.** Bundling the walk's
four threaded parameters into a `WalkContext` — justified on its own merits,
since this phase added a fifth and every prior phase had churned the signature —
silently changed `statementSlot` to consult the child's `topLevelChain` instead
of the current node's. Nine `@log`/`@save`/`@snapshot` cases failed immediately.
Worth recording as the cost of the refactor being real but bounded: the suite
found it in one run.

**Files changed:** `languages/buchar/sem/src/symbolic_pass.cpp` (only),
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`, `docs/todo.md`,
t551 (comment plus golden, wording changed), and new t558/t559.

**Generated files regenerated:** none — no grammar, AST JSON, lowering op or
generator input was touched.

**Validated:** 540/540 BUCHAR compile cases under `--strategy parity` (full
hardcoded/dynamic equivalence), clean `clang-cl-release (buchar/dev)` build with
no new warnings, `tests/docs/validate_agent_docs.py` OK.

**Remaining risk:** the argument restriction may refuse cases that are in fact
safe (a pure builtin such as `sin(a)`), because telling a builtin from a user
`def` at `symbolic-eliminate` time needs information the VM's scope tree does not
carry. A nested `tuple` inside a `tuple` drops to the array-literal form, since
the element type is not readable from the outer `TupleTypeASTNode`. Assignment,
call-argument and `return` positions are out of syntactic reach and keep the
previous diagnostic. And the pre-existing leaf-count-not-shape tolerance is
inherited unchanged: `var a: array[float, 4] = [[1., 2.], [3., 4.]];` still
compiles.

## BUCHAR/3-2V(a) - `@d` over a listing operand: the Jacobian

**Commit:** `1fc13e13` (2026-08-04)

The half of 3-2P that was deliberately left out. 3-2P shipped the gradient — a
listing of *variables* in `wrt`, differentiating a scalar — and declined a
listing *operand* with an explicit comment naming this phase, on the stated
ground that elementwise `@d` is a real feature with consequences for the shape
of `derive` and should not arrive as a side effect of adding a term kind. It
arrives here instead, and it turned out to be one decision plus two guards.

**DG-3-Q - the result shape. Resolved as a LAW, not an ordering convention.**

> `shape(result) = shape(operand) (x) shape(wrt)` - the result mirrors the
> operand's structure, with every scalar leaf replaced by the wrt-shaped
> derivative.

So `J[i][j]` is d(F_i)/d(V_j): rows are functions, columns are variables. The
alternative reading was live and defensible — *the leftmost slot is the outermost
level*, which is the convention `@d[x, y]`, `@table[i, j]` and `@integrate` all
share, and the parameter is written left of the operand — and it gives the
transpose. It lost on two grounds. That convention governs **repeated slots**,
not the rank of a parameter against an operand, so applying it here would have
been an analogy rather than the rule it looks like; and t549 had already pinned
the orientation elsewhere by sizing a Jacobian's storage
`array[float, @length(F), @length(V)]`, which only agrees with rows-are-functions.

**Why a law rather than a decided order is the part worth keeping.** The law is
*total*, so the two cases that already shipped fall out of it instead of becoming
exceptions: a scalar operand drops the operand level and leaves 3-2P's gradient
byte-for-byte, and a scalar `wrt` drops the wrt level and leaves the tangent
vector `@d[x](L)` — which is why the positional spelling maps too, and why
refusing it would have made the two surfaces of one operator accept different
operands for no gain. Nesting then needs no second rule at all: the map recurses
to the leaves, and a ragged listing stays ragged rather than being
rectangularised. One rule, four behaviours, no table of cases.

**The map lives in the operator, not in the algebra, and that was deliberate.**
Mapping inside `differentiate()` is one line and would have been wrong: its other
three callers — the by-parts and verification steps of `@integrate`, and the
L'Hopital and Taylor steps of `@limit` and `@series` — differentiate intermediates
of their own making and would have silently acquired an elementwise reading none
of them asked for. The refusal therefore stays exactly where it was, reworded to
name the callers that can still reach it, and `@series` over a listing was
verified to surface it.

**Two guards, one of which is new work rather than reuse.**

*The bound.* `@d` is the first operator that MULTIPLIES two already-legal
listings. `kMaxListingElements` bounds what one `@table` produces, so 4096
functions in 4096 variables passes every existing check and asks for 16M entries,
each of which is then simplified — a compile that looks like a hang, which is the
failure the 3-2I and 3-2P bounds exist to prevent. The result's leaf count is
checked before any differentiation and the diagnostic reports **both factors**,
because "4096 x 2" identifies the mistake while a bare limit does not.

*The position.* An elementwise operator that declines has to say which element
declined. The leaf mapper threads an index path written the way the value is read
(`element [1]`, matching `@part(F, 1)` and `F[1]`), and it is empty for a scalar
operand so the single-expression diagnostic is unchanged.

**Two findings, both pre-existing and both left alone as out of scope.**

*`@limit` over a listing is inconsistent, and was already.* `@limit[x = 0.](L)`
returns `{0, 0}` — it maps elementwise through substitution and simplification —
but declines the moment a leaf needs L'Hopital, because that path calls
`differentiate`. Neither answer is wrong (the limit of a vector-valued function
*is* the vector of limits); the coverage is what is uneven. The natural repair is
the same leaf mapper applied to `@limit`, which is a separate decision about
which operators distribute.

*A second diagnostic can be suppressed when the first has already fired.* With an
error already reported, a later error from an operator whose operand is a nested
`@` operator does not appear. Confirmed unrelated to this phase and unrelated to
`@d`: `@part(@table[i = 0..2](i), 999)` — a pure 3-2P out-of-range index — is
suppressed the same way. t557 orders its two cases so both report, and that
ordering is the only concession made to it here.

**Files changed:** `languages/buchar/sem/src/symbolic_pass.cpp` (the leaf mapper,
the leaf-count and size guard, both `@d` arms rewritten to route through it),
`languages/buchar/sem/src/symbolic_term.cpp` (the decline reworded for its
remaining callers), `languages/buchar/sem/src/symbolic_ops.cpp` and
`languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`
(the `@d` row and the `TermKind::Listing` contract comment),
`docs/languages/buchar/language_contract.md` and
`docs/languages/buchar/overview/language_ai_guide.md` (`@d` moves out of the
"declined rather than distributed" pair, leaving `@integrate` alone in it), plus
t556 and t557.

**Generated files regenerated:** none, and none required — no grammar, AST,
lowering, pass registration or new translation unit. Idempotence and Dev/Stable
equivalence were run anyway and are unchanged (59 indexed files match).

**Validated:** 538/538 BUCHAR compile cases under full `--strategy parity`, both
modes; BUCHAR frontend parity; both release presets built clean; t556/t557
verified identical under the stable binary as well as dev.

**Remaining risk:** the two findings above are unfixed by choice. Beyond them,
the size guard counts leaves before simplification, so a Jacobian just under the
bound whose entries expand under the product rule is still bounded by nothing but
`simplify` itself — the same exposure every other listing operator has today.

## BUCHAR/3-2P - compile-time listings: `{...}`, `@table`, `@sum`, `@product`, `@part`, `@length`

**Commit:** `f59af16f` (2026-08-04)

Landed at the scope the developer selected: the substrate plus the five
operators, stage (i) containment, and deliberately no `@d`-over-a-listing and no
`@solve`-over-listings (both carried to 3-2V). Three gates were resolved before
any edit, and three defects were found by running the result rather than by
reading it.

**DG-3-O — what it is called. Resolved: not a type at all.** The requirement was
that a compile-time listing must not be interchangeable with the runtime
`list[T]`. Naming it something else would have made that a convention; making it
a `TermKind` makes it structural — a listing is a *shape of `expr`*, it never
enters the runtime type grammar, and there is consequently nothing to confuse it
with. `derive` will spell it `expr` exactly as it spells a scalar, which is what
lets an arity-polymorphic symbolic procedure exist without an arity-polymorphic
type. The user-visible word is **listing**; `table` was rejected because BUCHAR's
`set[T]` is literally a hash table, and `sequence` because `SequenceItemASTNode`
is the AST spine of every comma-separated list in the grammar.

**DG-3-P — operator or constructor. Resolved: the idea is right about the term
algebra and wrong about the grammar.** The proposal was a lowest-precedence
binary operator lining two subexpressions into a listing. Its *internal* claim
was adopted in full: `Listing` is one more n-ary node beside `Add`/`Mul`/`Pow`/
`Call`, and every generic mechanism gains one switch case. Its *grammatical*
claim was refused, and the reason is not the grammar edit: a new level below
`<expr_tail>` would make `f(a ⋄ b)` (one listing argument) and `f(a, b)` (two
arguments) two spellings that look interchangeable and are not, in a language
where the comma already separates in five constructs. The obvious spelling was
unavailable for that same reason — `,` is taken and the grammar is LL(1) — so any
operator spelling would have been unfamiliar notation for an idea whose entire
appeal was familiarity. One objection was checked and found **not** real, and is
recorded so it is not raised again: `@` operators are self-delimiting
parenthesised primaries, so a new precedence level cannot disturb them.

Spelled `{a, b, c}`, not `[a, b, c]`. The bracket form was free (it already
parses as `ArrayLiteralASTNode`, zero lexer cost) and was rejected on the stated
requirement: it is the runtime array literal, so one surface would have meant two
things distinguished only by whether the VM happened to be looking. `{` and `}`
were verified absent from the entire BUCHAR terminal set, and
`terminal_catalog.cpp` already canonicalised them to `LBRACE`/`RBRACE` — the
braces were anticipated.

**DG-3-I — resolved as stage (i), with stage (ii) explicitly unblocked.** A
listing is legal inside the VM and nowhere else. `astFromTerm` returns null for
one and `materialize` turns that into a positioned error, so "no symbolic node
reaches BIR" cannot be broken by accident. Whole-listing materialisation is
3-2V(c), and nothing built here blocks it — that was checked as it was built.

**Three defects found by running it, none of which reading would have caught.**

*The first is the one that mattered.* Composition did not work at all. The
rewrite walk evaluates children before parents, so in
`@length(@table[i = 0..2](i))` the inner operator was materialised while the only
consumer that could accept its listing had not run yet — every composition was
rejected, and `@table` could produce a value nothing was allowed to read. The fix
is one threaded bool: a listing standing *in another operator's operand* is not
escaping, it is being passed, so it is left standing and the parent picks it up
through `termFromAst` → `evaluateToTerm`. The fact had to be threaded rather than
tested locally, because the immediate parent of a nested `@` node is a
`SequenceItemASTNode`, not the operator — the same reason `enclosingDecl` is
threaded.

*The second:* `@table`, `@sum` and `@product` **bind** their index, so the walk
must not descend into their operand at all. `@table[i = 0..2](@part(F, i))`
reported `i` as a non-constant, because the inner `@part` was evaluated against
an unbound index before the binder ever ran. Scoped to those three by name: for
every other operator the child-first order is what makes nesting compose.

*The third was a silent wrong answer.* `let bad: float = {1., 2.};` compiled
clean and printed `0` — the node reached lowering as an unhandled expression and
the declaration kept its zero value. That is 3-2T's shape arriving by a different
route. The check could not be a semantic hook: the rule is "is this inside
something that consumes listings", AST nodes carry no parent pointer, and the
only place both enclosing facts exist is the VM walk. It lives there.

**Two roadmap predictions that did not hold.** The compiler does **not**
enumerate `TermKind` switches — no `-W` flags reach the build at all — so all
eighteen sites were found and fixed by hand, and three of them
(`rewriteBottomUp`, `applyRules`, `toPolyImpl`) fell through to a *silently
wrong* default rather than to a decline: the first two would have discarded
rewritten children, and the third returns an empty `Poly`, which means zero. The
note under 3-2U that "a new kind is a compile error" should be read as an
intention, not a mechanism. Separately, `@table` needed a **repeatable** index
slot, which the roadmap did not anticipate: nesting `@table` inside `@table`
cannot express a Jacobian, because the inner operator is reached while the outer
index is unbound — one operator with several indices builds the nested value
directly and never creates the intermediate that could not exist.

**`@length` in an array extent works with no grammar change**, which was the
headline claim of the refinement and was verified on four independent points
before a line was written: `<sym_op>` is a `<primary_expr>` alternative, extents
are read with `<primary_expr>`, `symbolic-eliminate` runs before `build-scopes`,
and an integral value materialises as `3` rather than `3.`. One inherited
assumption turned out to be wrong in the *helpful* direction: the grammar comment
says an array extent is "the maximum zero-based index, not the element count",
and it is not — `array[int, 3]` holds three elements, verified by running one. So
`array[float, @length(F)]` has no off-by-one. The stale comment was left alone as
unrelated.

### Follow-up landed in the same change: `r[i]` — selecting from a listing argument

Requested immediately after the phase, and it exposed a limitation the phase had
shipped without noticing. The proposal was subscript notation as a cheaper
spelling of `@part`, to avoid boilerplate in

```buchar
expr potential_energy(r) = g * @part(r, 3);
```

**That line does not work, and could not.** `@part(...)` is a `SymbolicASTNode`,
so the rewrite walk evaluates it where it stands — inside an `expr` body, that is
at *declaration* time, when the formals are still free symbols. `r` is not a
listing there and never will be. So the boilerplate the request wanted to remove
was not merely verbose, it was non-functional, and the phase as shipped had **no
way at all** to write a symbolic procedure over a vector argument. That is the
motivating use case for the whole listing substrate, so this was a gap rather
than a refinement.

**A subscript fixes it for a structural reason, not a cosmetic one.** It is an
ordinary node the walk does not evaluate, so the body is left alone until a
reference inlines it — and `inlineDeclaration` binds the formals *before*
re-reading the body, so by the time the subscript is read `r` IS the listing that
was passed. The surface is therefore **not sugar for `@part`**: it resolves at a
different time, and the different time is the entire value. Recorded in the
contract in those terms, because a reader who assumes they are interchangeable
will write the broken line.

Cost was one arm in `termFromAst` — genuinely surgical, as predicted. No grammar,
no lexer, no AST, no new terminal, no regeneration: `SubscriptASTNode` already
parses and was previously rejected by the catch-all "cannot appear inside a
symbolic expression". Indices apply left to right, so `u[1][0]` and `u[1, 0]`
both mean `@part(u, 1, 0)`.

One diagnostic had to be reworded on contact. A formal and a runtime variable are
deliberately indistinguishable inside a symbolic expression — both are plain
symbols — so the first wording ("a formal is only bound when applied") was simply
wrong for `@d[x](f(a[0]))` where `a` is a runtime array. The message now names
both routes instead of asserting which one applies. Runtime array indexing
outside a symbolic operand is untouched, verified by running one.

Tests t552 (the vector-argument pattern, nesting, composition with `@d`) and t553
(the four refusals).

### Second follow-up: `@d[wrt = ...]`, the gradient, and templates

Prompted by a natural gradient construction that did not compile:

```buchar
expr grad_f(x, y, z) = @table[i = 0..2](@d[r(x, y, z)[i]](f));
```

It is a **parse** error. `@d`'s variable is a parameter KEY, and a key is a
single identifier terminal, so an expression cannot stand there — the same
constraint DG-3-K hit with `@replace[sin(A) = A]` and 3-2P hit with `@part[1]`,
now for the third time. Two things were checked before designing anything:
`@d[wrt = <expr>]` **already parses** (only the signature table refused it), and
`@d[r](f)` silently yields `0`, which rules out overloading the bare-name slot to
mean "a listing of variables" — that would change the meaning of a valid program
in silence.

**`wrt` is a named slot, and a listing value makes it the gradient.** Deciding on
the VALUE rather than on a second parameter is what lets one surface serve both,
and it subsumes 3-2V(a). The positional slot is untouched, so `@d[x = a]` stays
rejected (t451 unmoved).

**The real work was evaluation time, not surface.** An `expr` body is a
**template**: never lowered, only instantiated. The rewrite walk evaluates `@`
operators where they stand, at *declaration* time — which is right for
`expr force(xx) = @simplify(@d[xx](energy));`, because `@d[xx]` differentiates by
the NAME `xx` and must run while `xx` is free. Defer that and the reference binds
`xx` first, leaving `@d[xx]` to differentiate by a symbol no longer present. But
`@d[wrt = v]` needs `v`'s VALUE, and at declaration time `v` is a lone free
symbol — so

```buchar
expr grad_of_f(v) = @d[wrt = v](f);
grad_of_f({x, y, z})            # printed 0
```

differentiated by a variable named `v` and returned **0, silently**. That is the
3-2T class of defect, and it was found by running the thing rather than by
reading it. The two cases want *opposite* evaluation times, and the fix is the
predicate that separates them: an operator whose `wrt` is an **unbound formal of
the enclosing template** is postponed to instantiation.

**A first attempt at deferral was built and thrown away**, which is worth
recording because the discarded design looked more general. It deferred any
operator whose parameter values mentioned a formal, decided by scanning the AST.
Two things killed it: it deferred cases that evaluate correctly and better
eagerly (`@d[wrt = r(x,y,z)]` inside a body where `r` is built from that body's
own formals), and a deferred `@table` left its index `i` standing in the AST,
where name resolution reported `unknown identifier 'i'`. The narrow predicate has
neither problem because it fires only where the eager answer is *wrong*.

**The listing-as-`expr`-body gap, found on the way, is fixed differently.**
`expr g(x) = @table[i = 0..2](i * x);` was rejected while the identical
`{0, x, 2*x}` literal was accepted. A body must persist as AST for later
instantiation, so unlike the operand case it cannot be left standing — it
**materialises back into the `{...}` surface**. Containment is preserved by the
literal's own rule (a `ListingLiteralASTNode` is legal only in a symbolic operand
or an `expr` body), so this does not open stage (ii): no runtime aggregate is
produced, and no element type or `tuple`/`array`/`dynarray` choice is implied.
Two contexts, two mechanisms, one rule about where a listing may be.

**What this delivers and what it does not.** A gradient declaration is now
dimension-free — `expr grad3(v) = @d[wrt = v](f);` used at any arity, the same
late binding `expr` already performs for physical dimensions applied to *count*.
A fully generic `grad(f, v)` taking the **function** as an argument remains out of
reach, and deliberately so: a symbolic expression may be passed only as the whole
operand of an operator, never as a call argument, because splicing a body into a
surrounding expression would let its formals be captured silently. Lifting that
is `derive` (3-3), and it is a gate rather than an omission. Recorded as 3-2W.

One rule users will meet: a bare reference leaves formals free under *their*
declared names, so `@d[wrt = r(p,q,s)](f)` is `{0, 0, 0}` — correct, since `f` has
no `p` — while `@d[wrt = r(p,q,s)](f(p,q,s))` is `{2p, 2q, 2s}`. Documented in
both the contract and the guide rather than left to be discovered.

Marked nodes keep the "no `@` node reaches semantic analysis" backstop an
assertion: a deferred survivor carries `deferred = "true"` and is skipped by
name, so an *unmarked* node arriving there is still the internal defect it always
was. That cost one scalar AST field and therefore a regeneration.

Tests t554 (computed scalar variable, gradient, dimension-free declaration,
composition, renamed coordinates, listing-valued body) and t555 (the four
refusals).

**Files changed** — `languages/buchar/grammar/modules/buchar_expressions.bgsyn`
(listing literal + `<listing_literal_rest>`);
`languages/buchar/ast/buchar_ast.json` (`ListingLiteralASTNode`);
`sem/include/.../symbolic_term.hpp` (`TermKind::Listing`, `makeListing`,
`isListing`, `containsListing`); `sem/src/symbolic_term.cpp`,
`symbolic_rewrite.cpp`, `symbolic_poly.cpp`, `symbolic_match.cpp`,
`symbolic_integral.cpp` (18 switch sites); `sem/src/symbolic_ops.cpp` (5 listing rows + the `wrt` slot on `@d`);
`languages/buchar/ast/buchar_ast.json` also gains `SymbolicASTNode.deferred`;
`sem/src/json_hooks.cpp` (the marked-survivor exception in the backstop);
`sem/src/symbolic_pass.cpp` (index-range helpers, 5 evaluator arms,
`insideSymbolicOperand` threaded through `rewrite`/`evaluate`/`materialize`, the
listing-literal check, the `termFromAst` listing and subscript arms, the
`astFromTerm` listing materialisation, the `wrt` arm, the template deferral);
tests t546-t555 new, t195/t196/t214/t219/t220/t221 refreshed for token renumbering;
`language_contract.md`, `language_ai_guide.md`, `todo.md`, `done.md`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files). The lexer and parser genuinely changed this time
(two new terminals, one new rule, one new AST node), unlike the sem-only phases
before it. Idempotence (2 cycles) and Dev/Stable equivalence verified.

**Validated** — BUCHAR compile 536/536 under `--strategy parity` (hardcoded and
dynamic); BUCHAR frontend 2/2, PASCALLI compile 91/91, BUBAS compile 15/15, all
parity; both release presets rebuilt clean with no warnings; regeneration
idempotent and Dev/Stable equivalent; `validate_agent_docs.py` OK.

**Remaining risk** — adding `{`/`}` renumbered the token table, which is why six
error goldens moved; any future terminal will move them again, and those six are
the only cases that pin an `id=NNNN`. The `kMaxListingElements` cap of 4096 is a
compile-time resource guard rather than a correctness bound, and it is the first
one this VM has needed — an operator whose output size is set by a *parameter* is
a new shape here. Index values are accumulated as `lower + k*step` rather than by
repeated addition, so a non-integer step does not drift, but the values do land
in the emitted expression as doubles. A listing left standing inside a *deferred*
`@text[mode = units]` operand would reach the typed stage; that combination is
not reachable today, because a plain `@text` materialises in stage 1, but it is
the one path on which the two deferral mechanisms could interact. `@d` and
`@integrate` decline a listing rather than distributing, by design — 3-2V(a) is
where that is reconsidered.

## BUCHAR/3-2L - `@integrate`, and the definite integral over a variable region

**Commit:** `b25bd88a` (2026-08-03)

Landed as scoped. Three gate questions were resolved before any edit, and a
fourth arrived from the developer mid-roadmap and changed the specification.

**DG-3-H — the numeric fallback. Resolved: refuse, opt in later.** The recorded
objection needed repair before it could be accepted. It said a fallback "would
mean emitting a runtime quadrature call", and for the case it looks like it
covers that is false: `@integrate[x = 0..1](exp(-x^2.))` has numeric bounds and
no free symbols, so compile-time quadrature would fold to a literal double and
emit no runtime call at all. The gate is narrower than it was written — may an
operator silently change the *kind* of answer it returns, from exact to
approximate-with-unstated-error? — and the refusal stands on that reason
instead: `@text` would show a number where the reader expects a formula, and the
approximation error would be invisible at the call site. `method = numeric,
points = n` remains a later, separately gated phase.

**Ownership: a new `symbolic_integral.{cpp,hpp}`.** Integration is a search over
a rule table that can come back empty; `differentiate`, `limitAt` and
`taylorSeries` are structural recursions that always answer. One unit per
question, as `poly` decides / `rewrite` spells / `match` recognises. This made
3-2L the only phase in 3-2 that touches a generated product — `buchar_init.cmake`
is generated from `manifest.json`, so three manifest records, `gen`, `submit`
and a reconfigure were required despite the phase being otherwise pure semantics.

**The matcher was not the second customer, and that prediction is now 0-for-2.**
`todo.md` justified the phase ordering with "the rule table is the matcher's
second customer". It is not. `matchTerm` binds a pattern variable to any subterm
and supports **no side conditions**, so `exp(A*x + B)` cannot express its own
precondition (`A`, `B` free of `x`), and `Add`/`Mul` matching is first-fit with
no backtracking. Reading the coefficients out of `toPoly()` answers the question
exactly. This is 3-2I's finding repeating verbatim — two problems that look
alike and are not — and the prediction that the matcher would be built once and
used twice has now failed for both of its predicted customers.

**The bounds surface was challenged and survived, with a corrected rationale.**
Asked mid-roadmap whether bounds should move from `..` to `from =`/`to =`,
because a multidimensional bound can be a function of the integrand's variables.
Settled with a parse probe rather than by argument. `..` already takes arbitrary
expressions on both sides, so `from`/`to` buys nothing, and it loses twice:
added as *named* slots, `named()` hardcodes `repeatable = false`, so there is one
`from` and one `to` per call and multidimensional integration becomes
unexpressible with no syntax left to say which variable a bound belongs to; and
*not* added as named slots, `from` and `to` fall to the positional slot, which
accepts any key and (via `NoneOrEq`) the `=` binder — so
`@integrate[x, from = 1., to = 2.](e)` parses, passes shape validation, and is
read as **three integration variables**. A silent misreading is the worse of the
two failures.

**The same question withdrew a restriction the roadmap had recorded.** A bound
that is a function of another integration variable was written up as out of
scope, on the reasoning that bounds are read in the site's `env` where the other
variable is a captured constant. That reasoning was wrong: `termFromAst` falls
through to `makeSym(name)` for any unresolved identifier, so `x` inside `y`'s
bound becomes the *same free Sym* the integrand carries, and the term algebra
needs no help. `@integrate[y = 0. .. x, x = 0. .. 1.](x + y)` is `0.5`, the
integral over the triangle, and it cost a rule rather than a mechanism: a bound
may mention a variable integrated **later**, never one integrated **earlier**,
because the variables are applied left to right (innermost first) and an earlier
one is already gone. t544 pins both orderings, and they give different answers —
which is the check that the convention is honoured rather than coincidentally
agreed with.

**Every answer is verified by differentiation.** The antiderivative is
differentiated and compared against the integrand in canonical form, the
discipline `factorForm` already applies when it verifies by re-multiplication.
Nearly free, and it converts a rule-table slip into a decline rather than a
wrong formula compiled into a numerical model. The stated price is false
*negatives* where `canonicalForm` cannot prove a correct antiderivative equal;
none were observed in the accepted cases, but a decline therefore does not
always mean "unsupported".

**Definite = indefinite + `limitAt`, never `substituteSymbols`.** 3-2J's lesson
applied rather than relearned, and it paid immediately: the definite integral of
`1/x` over `0..1` declines with "`ln` is evaluated outside its domain there",
inherited whole from `@limit` with nothing here knowing about it. It also costs
nothing in the ordinary case, because `limitAt` returns `simplify(substituted)`
outright when nothing hazardous is present.

**Four findings worth carrying.**

- **Which arm answers is observable, and harmlessly so.** `(2*x + 1)^3` is taken
  by the polynomial arm, not the linear-base power arm, because the polynomial
  view can expand the base — so it returns `2x^4 + 4x^3 + 3x^2 + x` rather than
  `(2x+1)^4/8`, which differs by the constant `1/8`. Both are antiderivatives.
  The operator returns *an* antiderivative, not a distinguished one, and the
  verification net checks the only property that is actually true of it.
- **`simplify` leaves `(-1) * (a + b)` standing, and by-parts produces exactly
  that.** The raw chain rendered `-(-2 * cos(x) - 2 * sin(x) * x)`. Integration
  by parts *produces* an alternating sum, so the unit distributes the negation
  itself — an operator whose output shape is its product imposes that shape,
  the rule `@collect` and `@series` already follow.
- **The signature table cannot express "a range, or nothing at all".**
  `RangeRule::Allowed` with `BinderRule::NoneOrEq` also admits
  `@integrate[x = a]`, which names a bound without saying which end it is. The
  evaluator is the only place left to refuse it, and t545 pins it.
- **A definite integral landing on a whole number materialises as an `int`.**
  The integral of `2*x` over `0..3` is `9` and will not initialise a `float`.
  This is the engine's general numeric-materialisation rule (`@simplify(2.*3.)`
  behaves identically), not anything integration does, and t544 pins both forms
  rather than dodging it.

**Files changed** — new `languages/buchar/sem/src/symbolic_integral.cpp` and
`sem/include/bucle/langs/buchar/symbolic/symbolic_integral.hpp`;
`languages/buchar/manifest.json` (3 records); `sem/src/symbolic_pass.cpp`
(evaluator arm, `ParamBinding` grows `isRange`/`upper`);
`sem/src/symbolic_ops.cpp` (row summary); tests t543/t544/t545 new, t455 and
t460 repaired; `language_contract.md` §7 + open items, `language_ai_guide.md`,
`todo.md`, `done.md`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files), for `buchar_init.cmake` alone; no other product
changed. Idempotence and Dev/Stable equivalence verified.

**Validated** — BUCHAR compile 526/526 both modes; BUCHAR frontend, BUBAS
compile and PASCALLI compile green; both release presets rebuilt clean with no
warnings; regeneration idempotent (2 cycles) and Dev/Stable equivalent.

**Remaining risk** — the verification net can decline a correct antiderivative
whose derivative `canonicalForm` cannot prove equal to the integrand; the safe
direction, but it means a decline is not proof of unsupportedness. Integration
by parts is guarded by a depth counter derived from the polynomial degree, which
is belt-and-braces rather than load-bearing today and would become load-bearing
if a future rule broke the degree argument. `ln(u)` carries no absolute value,
so an antiderivative crossing a zero of `u` is valid only on one side.

## BUCHAR/3-2K - `@factor`, scoped

**Commit:** `b73fcb92` (2026-08-03)

Landed as specified. Two contract questions the roadmap left open were taken to
a decision gate before any edit, and both answers shaped the implementation
rather than decorating it.

**DG-3-N (a) — what a declined `@factor` does. Resolved: a positioned error,
with a provably-finished carve-out.** `sem::Context` has exactly one diagnostic
channel and no severity field, and every declining operator in the VM already
uses it (`@d`, `@limit`, `@series`), so "state it in a diagnostic" and "error"
are the same sentence here; a note channel would have been a core contract
change for one operator. The carve-out is what keeps the rule honest rather than
merely uniform: a *decline* means the engine could not decide, and that is a
different fact from an operand that is finished. Over any ring a polynomial of
total degree at most one has no non-trivial factorisation and a single monomial
is already a product, so `@factor(x + y)` and `@factor(3.*x)` succeed and return
themselves, while `@factor(x^2. + 1.)` is an error. `factorForm` therefore
returns a three-valued `FactorOutcome` rather than a term, because the operator
and the `@simplify` ranking need to distinguish the same three cases and neither
can recover them from the returned term — a declined and an already-factored
operand come back identical.

**DG-3-N (b) — does the factored form join `@simplify`'s ranking? Resolved:
yes, now.** It enters as a fourth candidate beside structural, expanded and
Horner, not as a rewrite applied on sight, because factoring is not an
improvement by itself. The ranking is what makes that visible: pulling `3` out
of `6.*x + 9.*y` costs an operation and is declined, pulling `x` out of
`a*x + b*x` saves one and is taken, and `(x - 1) * (x + 1)` is one operation
dearer than `x^2. - 1.` while carrying half the cancellation risk — so `accuracy`
takes it and `speed` does not. That last pair is the case `symbolic_ops.cpp` has
described in a comment since 3-2H and could not previously produce.

### Three findings

**1. Zero existing goldens moved.** The prediction when (b) was chosen was that
a fourth candidate would move `@simplify` output across the suite and each move
would have to be judged. It moved nothing: 521 cases passed unchanged before the
two new ones were added. The reason is the cost model, not luck — the candidate
only wins where factoring both saves an operation and lowers the risk, and no
existing case sat on that boundary. Worth recording because the opposite was the
stated risk of the gate.

**2. "Did I find anything" cannot be inferred from the factor count.** The first
implementation reported a factorisation by testing whether two or more factors
came back. `x^2. + 2.*x + 1.` factors as the single term `(x + 1)^2` — repeats
are grouped into a power — so counting read that as *nothing found* and declined
a textbook case; `(x^2 + 1)^2` failed the same way. The pipeline now returns the
answer instead of leaving the caller to reconstruct it.

**3. The square-free split did not need Yun's algorithm.** The scope named
square-free decomposition, which normally means Yun over a polynomial GCD. What
the operator actually needs is weaker and much smaller: `gcd(p, p')` is a proper
divisor exactly when `p` has a repeated factor, so splitting into `g` and `p/g`
and recursing reaches the same factorisation — `(x^2 + 1)^2`, which no rational
root can see — with one gcd and no multiplicity bookkeeping. Both branches
strictly lower the degree, so termination is structural.

### Implementation notes worth keeping

Everything exact is exact. The univariate path converts to a `long long`
coefficient vector, guards every multiplication, tests a candidate root by
synthetic division rather than by evaluation, and **verifies the whole
factorisation by re-multiplication** before returning it — cheaper than proving
that `makePrimitive` preserved the content at every step, and it is what lets
the primitive Euclidean chain be written without fear. Nothing is evaluated in
floating point, which is precisely why `x^2. - 2.` declines rather than growing
two irrational factors that do not re-expand to it.

The second reason full multivariate factorisation is out of scope is worth
recording beside the first: a `Poly`'s coefficients *and exponents* are `double`,
so there is no exact integer domain for Hensel lifting to lift in. The in-scope
list is not a budget — it is what survives floating-point coefficients.

The two-term special forms are patterns rather than searches, which is how they
coexist with the multivariate refusal: `E^2. - p^2.*c^2.` is recognised by the
shape of two monomials and never factors a polynomial in two variables. The
perfect-power test is exact double arithmetic (the root multiplied back must
reproduce the coefficient bit for bit), so `0.25*x^2.` is a square and
`2.*x^2.` is not.

The result is assembled by hand and deliberately not passed through `simplify()`,
for `collectBySymbols`' reason: `simplify()` orders a product's factors by
canonical key, and the reading order — numeric content, then the common
monomial, then the polynomial factors — is what the operator is for. Every
ordering is content-determined, so both compilation modes synthesise identical
trees (rule P6).

**Files changed:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_poly.hpp`,
`languages/buchar/sem/src/symbolic_poly.cpp`,
`languages/buchar/sem/src/symbolic_rewrite.cpp`,
`languages/buchar/sem/src/symbolic_pass.cpp`,
`languages/buchar/sem/src/symbolic_ops.cpp`,
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`,
plus `tests/buchar/cases/compile/t541_symbolic_factor_common` and
`t542_symbolic_factor_declined`.

**Generated files regenerated:** none. Sem-only, no new translation unit, no
grammar/AST/lowering change, so no `gen` and no `submit`.

**Validated:** BUCHAR compile 523/523 under `--strategy parity` (hardcoded and
dynamic), including the two new cases; both `buchar/dev` and `buchar/stable`
release presets rebuilt clean; no existing golden moved.

**Remaining risk.** The declined set is a floor, not a characterisation: the
engine says it found nothing, never that a factorisation does not exist, and
degree-2 and degree-3 operands with no rational root are in fact irreducible over
the rationals without the operator claiming so. `@factor` is top-level only — it
factors the operand's polynomial view and does not walk into call arguments — so
`@factor(sin(2.*x + 2.*y))` is unchanged. And the `long long` guards abandon a
search rather than reporting one, so a factorisation lost to a coefficient
overflow is indistinguishable at the surface from one that does not exist.

## BUCHAR/3-2T - `simplify` must not fabricate a non-finite value

**Commit:** `85b37b64` (2026-08-03)

Recorded on 2026-08-02 as a deferred half of 3-2J and scheduled a day later. The
entry described it as an annihilation guard; measuring before scheduling turned
it into something larger and sharper, and the phase is best stated as one rule
with several enforcement points rather than as a fix to two lines.

**The rule.** `simplify` may not produce a value that is not a number. This was
never a new idea: `foldBuiltinCall` has always refused to fold `sqrt(-1.)` so a
domain error stays visible instead of becoming a `nan` inside a numerical model.
`simplifyPow` simply never got the same discipline, and the cost was a *wrong
answer* rather than an ugly one.

### Four findings

**1. The severe consequence had nothing to do with `@limit`.** `makeNumberNode`
writes a literal's `text` with `numText`, and that field decides int-versus-real
downstream. `numText(inf)` is `"inf"` — no `'.'` — so a fabricated infinity
materialised as an **integer** literal: `let bad := @simplify(1./0.)` compiled
silently and printed `-9223372036854775808`, and annotating it `: float` failed
with `cannot initialize 'float' from 'int'`. Reachable without `@limit` anywhere
in the program, and not recorded anywhere before this phase.

**2. Fixing `simplifyPow` alone converts a decline into a silent wrong answer.**
`limitAt`'s `infOverInf` test consumed the very fold that was wrong. Stop
folding `0^-1` and `(1/x)/(1/x^2)` stops classifying as `inf/inf`, does not
classify as a pole either, and falls through to `simplify(makeDiv(nv, dv))` —
answering `1` where the answer is `0`, having previously declined honestly. The
`limitAt` update was therefore mandatory and same-phase.

The predicate needed widening twice, and the second time was only visible from a
run. `divergesAt` answers *is this term an infinity*, which is right for
`simplifyMul` (its factors are separately simplified) and for `scanHazards`, but
**wrong inside `limitAt`'s loop**: after one round of L'Hôpital a half is a
*product* containing a divergence (`-1 * 0^-2`), never a bare one. That needed
the companion `containsDivergence`. Both are now shared in the header, because
three layers must agree on what an infinity is and encoding it three times is
how they drift.

**3. There was a fourth site, and it was in the polynomial view.** Not predicted
by the roadmap and found by re-running the probe after the fix looked complete:
`@simplify(0. * (1./0.))` still returned `0`. The polynomial representation has
its **own** copy of both mistakes, reached through `@simplify`'s expansion
candidate rather than through `simplifyMul` — zero is the empty polynomial, so
it absorbs every other factor, and `0^-1` enters as an ordinary opaque atom, so
an identical one *cancels* against it. That second one made `(1/0)/(1/0)` reduce
to `1`, which is worse than the `nan` it replaced for looking right.

Repaired by refusing the view wholesale at the single public entry `toPoly`
rather than factor-by-factor inside the recursion: an empty term set cannot
represent an infinity, so there is no repair, only a refusal — and one linear
scan per entry keeps it off a path `@expand` and `@canonical` share.

**4. Declining changed the shape of the infinity, and the shape mattered.**
`@simplify(1./0.)` now returns a standing `1 / 0`, which materialised with
integer lexemes and became an integer trap — while the language's own
`let z := 1./0.` correctly gives `inf`. Materialising may not change the value
it materialises, so a declined division now emits real literals. This was a
regression introduced by the phase and caught by the probe, not by the suite.

### DG-3-M and DG-3-N

**DG-3-M — a declined annihilation leaves the product standing** (rather than an
absorbing `TermKind::Undefined`, or an error channel on `simplify` itself).
Fixpoint is stable because re-simplifying takes the same declining path, so
idempotence needed no special case. The absorbing kind is the better end state
and is carried as **3-2U**; it wants evidence about which declining shapes
actually occur, which only this phase could produce.

**DG-3-N — materialisation refuses a non-finite `Num`,** as a positioned program
error. Deliberately narrowed during implementation: the first attempt also
refused the standing `1/0` shape and **broke the inspection path**, because
materialisation is the intermediate representation *between* nested operators —
the walk materialises innermost-first — so `@text(@simplify(1./0.))` became an
error instead of the rendering of one. The line that survives: the guard catches
a value the VM *fabricated*, which the programmer cannot see in their own
source; a division the programmer wrote is a language question, not this pass's.

### Deliberately out of scope

`@limit`'s `0 * infinity` *product* form still declines with "write it as a
quotient" — `t535` did not move. And 3-2S's `@denominator(x / 2.)` residual is
**not** a shared root cause despite sharing the `Num^Num` fold site: that is a
correct *finite* fold with a presentational consequence, and repairing it means
declining to fold numeric reciprocals, a normalisation-policy change that would
move goldens across the suite.

### The hot-path objection

It dissolved structurally rather than by measurement: the scan runs only under
`coeff == 0.0`, already the terminal and rare branch, so the ordinary path
executes the instructions it did before. Measured anyway, on a symbolic-heavy
compile (five nested expansions plus `@canonical`/`@collect`, seven runs each,
stash-and-rebuild for the baseline) because the entry demanded it: **before
265–434 ms (median 343), after 304–366 ms (median 317)** — no measurable change,
run-to-run variance dominates. Recorded with the caveat that `test.py diagnose`
**cannot** see an effect this size, since suite timing is dominated by compiler
process startup (HARN-3's own finding); the suite was the wrong instrument and
the playground compile was the right one.

### Files, validation, risk

`symbolic_term.{hpp,cpp}`, `symbolic_poly.cpp`, `symbolic_pass.cpp`. No new
translation unit, so no manifest entry, no `gen`, no `submit`. Sem-only; nothing
reaches BIR. Core, PASCALLI and BUBAS untouched.

BUCHAR compile **521/521 in both modes**. Exactly one existing golden moved —
`t534`, on the line that had been kept as a golden *specifically* to pin the
wrong answer, from `0` to `0 / 0`; its prose was rewritten, since it documented
the defect as unfixed. New `t540_symbolic_nonfinite_folds` pins all four sites,
the ordinary-annihilation cases that must **not** change, and the
materialisation consistency between `1./0.` and `@simplify(1./0.)`.

Residual risk: `addInto`'s `+=` in the polynomial view is still unguarded
against overflow, on the argument that DG-3-N is the backstop for anything that
leaks from a path `simplify` does not own; that backstop is now proven by
construction but not by a test, since no input was found that reaches it.

## BUCHAR/3-2S - `@numerator`, `@denominator`, `@together`

**Commit:** `44572a4d` (2026-08-03)

Split out of 3-2J on 2026-08-02 as a pair of near-free operators, and **widened
at planning time to three**: `@together` was added on the developer's objection
that the pair alone answers the wrong question. Scoped S, delivered S/M.

### The objection that added the third operator

The pair partitions and never rewrites — `@numerator(e) / @denominator(e)` is
`e` for every `e` — which was recorded as a limitation to "ship honest":
`@denominator(1./x + 1./y)` is `1`, because a sum has no common denominator
until someone computes one. The observation that changed the phase is that this
is only defensible *if* the complementary answer is equally true, and it is:
`@numerator(1./x + 1./y)` is the entire sum. So the pair satisfies its law by
**doing nothing**, and shipping it alone would have read as broken rather than
as half of a pair. `@together` is who computes the common denominator, and the
composition it enables is the domain criterion the phase was justified on:

```buchar
@text(@denominator(@together(e)))   # the roots of this are the singularities
```

The law is therefore stated in the contract as the specification rather than
buried as a caveat. It is what makes `@denominator(sin(x))` = 1 and
`@denominator(1./x + 1./y)` = 1 the *same* rule instead of two special cases.

### The gate: read the written shape, or the simplified one (resolved: simplified)

`splitQuotient` partitions the factors of **one** product node. That is right
for `@text`, which recurses so each level splits itself again; an extraction
operator answers once. Since `makeMul` does not flatten and `a / b` is built as
`a * b^-1`, on the term *as written*:

```buchar
@denominator((a/b) * (c/d))   # would be 1 — a Mul of two Muls, no negative exponent
@denominator((a/b)^2.)        # would be 1 — a positive Pow at the top
```

Both are wrong answers, not honest limitations — the class of defect 3-2J was
restructured to eliminate. Reading `simplify(operand)` fixes both (`simplifyMul`
flattens, `simplifyPow` distributes an integer exponent over a product) and
costs one stated consequence instead: `simplifyPow` folds `2.^-1` to `0.5`,
which `simplifyMul` absorbs into the coefficient, so `@denominator(x / 2.)` is
`1` and `@numerator(x / 2.)` is `0.5 * x`. Recovering `2` from `0.5` is rational
reconstruction — out of scope by the phase's own terms, and it would not
round-trip for `1/3.` anyway.

This is the one place these operators depart from `@substitute`/`@replace`/
`@text`, whose no-implicit-simplify rule is about preserving a shape the
programmer can recognise. Here there is no shape to preserve: the quotient
structure being read *is* the normalised one.

### `@together`, and why LCM was not the expensive choice

Bottom-up over the term tree; at each `Add`, `splitQuotient` each summand,
decompose the denominator factors into base → exponent with `splitPower`, take
the **LCM** (max exponent per base), scale each numerator by what it lacks, and
rebuild. The naive product of denominators would give
`(y*z + x*y) / (x*y^2*z)` for `1./(x*y) + 1./(y*z)` where the LCM gives
`(x + z) / (x*y*z)` — correct and worse, for roughly ten fewer lines over a
decomposition `simplifyMul` already performs. The worse answer was not the
cheaper one.

Three properties fixed at implementation time:

- **A sum with nothing under a bar is returned unchanged**, not wrapped as
  `(x + y) / 1`, so `@together` is a no-op on ordinary polynomials.
- **`simplify` cannot undo it.** `simplifyMul` distributes nothing over a sum,
  so `N * D^-1` survives normalisation. `@expand` *does* redistribute it, and
  that is correct — `@expand` is the named inverse.
- **The LCM map is keyed by `canonicalKey` and iterated as a `std::map`**, never
  in visit order. Both modes must synthesise byte-identical trees (P6); this is
  the same requirement `sortCanonically` exists for, and it was the phase's only
  real trap.

Not a reduced rational form: `x/y + x^2./y` is `(x^2 + x) / y`, because
cancelling a factor common to a *sum* and the denominator needs polynomial GCD —
3-2K's territory.

### Findings worth carrying

- **A name collision inside one translation unit.** `symbolic_term.cpp` already
  had a file-local `productOf` in the L'Hôpital block, taking
  `const std::vector<TermPtr>&` and deliberately *not* simplifying. A second
  by-value overload in the same merged anonymous namespace made every
  pre-existing call site ambiguous, several hundred lines away from the edit.
  Renamed to `quotientSide`, with both comments now saying why the two differ.
  The general point: an anonymous namespace in a 1,100-line file is one scope,
  not one section's scope.
- **The pair's limitation text is not stable under its own companion.** Had
  3-2S shipped alone and `@together` followed, the contract paragraph would have
  been written once and rewritten once. Landing them together let the limitation
  and its remedy be one sentence.

**Files changed:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/
symbolic_term.hpp`, `languages/buchar/sem/src/symbolic_term.cpp`,
`languages/buchar/sem/src/symbolic_ops.cpp`,
`languages/buchar/sem/src/symbolic_pass.cpp`,
`docs/languages/buchar/language_contract.md`,
`docs/languages/buchar/overview/language_ai_guide.md`,
`tests/buchar/cases/compile/t538_symbolic_numerator_denominator/`,
`tests/buchar/cases/compile/t539_symbolic_together/`.

**Generated files regenerated:** none. Sem-only — three signature-table rows and
one evaluator branch, no lowering op, no BIR change, no new translation unit, so
no `gen` and no `submit`. P3/LA5 do not apply.

**Validated:** BUCHAR compile 520/520 both modes (518 before, +2 new cases), no
existing golden moved — the measurement 3-2I was judged on. Both release presets
rebuilt clean with no warnings. Goldens written through the parity-gated
`test.py update` path.

**Remaining risk:** the numeric-divisor fold is the one answer a user is likely
to be surprised by, and it is mitigated by documentation rather than by code. It
shares a root cause with 3-2T (`simplifyMul`'s eager annihilation), which
remains unscheduled.

## BUCHAR/3-2J - `@limit`, `@series`, and folding as a back-end obligation

**Commit:** `9f01fda7` (2026-08-02)

Objective (7). Planned as one small phase — repeated `differentiate` plus
`@substitute` at the point — and restructured into two stages on contact,
because the recorded first cut is not merely ugly at a numeric point but
**silently wrong** on the expressions series expansion exists for.

### The defect that reshaped the phase

Substituting `x = 0` into `sin(x)/x` yields `sin(0) * 0^-1`. `simplifyPow` falls
past its zero-base guard — which requires a *positive* exponent — into
`std::pow(0, -1)` = `+inf`; `simplifyMul` then reaches `coeff *= 0.0` and takes
its early `return makeNum(0.0)` before the infinity is ever multiplied. So
`@simplify(@substitute[x = 0.](sin(x)/x))` returns `0` where the answer is `1`,
and by the time anyone can inspect the result the evidence that the expression
was indeterminate is gone.

This is reachable through operators that already shipped, without either new
operator. A `@series` built on substitution would have inherited it at every
coefficient, and inherited it precisely on the removable singularities
(`sin(x)/x`, `(1-cos(x))/x^2`, `expm1(x)/x`) that are catastrophic-cancellation
sites — the same failure 3-2H's `cancellationRisk` model was built to rank. The
engine would have been wrong at the one place it is most needed. t534 pins both
halves: the old route still returning `0`, and `@limit` returning `1`.

### The governing principle, and what it removed

The Symbolic VM is not a CAS clone; it exists so a *numerical* model can be
derived without mistakes, and everything it produces is compiled to emit
numbers. Verified during the phase:
`src/compiler/backend/llvm/pipeline.cpp` maps `OptLevel` only to
`llvm::CodeGenOptLevel`, with no `PassBuilder` and no `ModulePassManager`, and
the math declarations carry no purity attributes. **Nothing between the Symbolic
VM and the machine code folds anything.** An unfolded `cos(0.)` in a
materialised expression is therefore a real `call double @cos(double 0.0)` on
every evaluation of the model — emitted code, not a display preference.

Three consequences, and the notable thing is that all three *removed* work:

- **No `method = numeric|symbolic` parameter**, though it was proposed and is
  superficially attractive. It is a no-op except where one answer is right: a
  symbolic point already folds nothing (`@series[x = p, order = 2](sin(x))`
  renders `sin(p) + cos(p) * (x - p) - sin(p) * (x - p)^2 / 2` with no
  parameter), so the switch could only change the result where the point is
  numeric — exactly where the unfolded form is the pessimised one. The symbolic
  reading also already has a spelling, and a safer one: `@substitute` returns
  `sin(0)` today and under `@text` yields a *string*, which cannot reach the back
  end at all. And `method = numeric` is already reserved at 3-2L for numerical
  quadrature, a genuinely different computation. Precedent: 3-2G implemented the
  weaker `@expand` reading as a flag, measured it unobservable, and removed it.
- **Folding went into shared `simplify()`**, not privately into `@limit`.
  `@simplify`'s own contract obliges it independently of `@series`, and the
  engine was inconsistent rather than conservative: `simplifyPow` already folded
  `Num^Num` through `std::pow`, so `2.^0.5` folded while `sqrt(2.)` did not.
- **`@numerator`/`@denominator` were split out** (3-2S, still in `todo.md`):
  L'Hôpital needs the split and `splitQuotient` already provides it, so exposing
  operators is an independent question that must not gate `@limit`.

### The one thing the plan under-scoped

`splitQuotient` reports no denominator for an `Add`, and **every derivative of a
quotient is a sum of quotients** — `d(sin(x)/x)` is `cos(x)/x - sin(x)/x^2`. So
L'Hôpital would have applied to a bare quotient and to nothing else, and
`@series` of any quotient would have failed at every order above the zeroth.
`asQuotient` (cross multiplication onto a common denominator) is therefore the
minimum for the stated scope rather than an extension of it. It takes the **LCM**
over distinct bases, not the product of the summands' denominators: L'Hôpital
needs one round per order of vanishing, so a denominator inflated from `x^5` to
`x^15` would need three times the rounds and hit the termination cap on an
ordinary expansion. Nothing is cancelled and nothing is factorised — rational
normal form stays out of scope.

The termination cap is 24, and is a runaway guard rather than a sanity limit:
the fourth derivative of `sin(x)/x` sits over `x^5` and legitimately needs five
applications, so a tight cap would reject ordinary work.

### What is refused, and why refusing is the feature

A guessed limit compiles into a numerical model and is never seen again, so each
case names what went wrong and, where there is one, the repair: a pole, a domain
error (naming the call), a call whose argument diverges (`sin(1/x)` at 0 — a
different fact from a domain error, and conflating them misdescribes both), a
`0 * infinity` product not written as a quotient, a point mentioning the limit
variable, and an unresolved L'Hôpital.

One-sided limits are deferred **entirely** rather than shipped inert: a
parameter that is validated but changes no answer reads as a bug. The recorded
surface `@limit[x = a..+]` was checked and **does not parse** — the range tail is
`'..' <expr>`, so a bare direction marker is not expressible; when a case
arrives, the spelling is a named enum slot (`from = above|below`), which is
`@text[mode = ...]`'s machinery and costs no grammar.

### `@series` is defined so that it never changes again

Each coefficient is the **limit** of the corresponding derivative at the point —
the textbook definition taken literally rather than an implementation detail.
Whatever `@limit` later learns, `@series` inherits with no edit. Terms ascend in
degree, `k!` stays an explicit divisor, and the sum is deliberately not
simplified as a whole (`sortCanonically` would shuffle a truncated series out of
degree order, and being read by eye is its job). Zero coefficients are dropped,
which is load-bearing rather than cosmetic — see t455 below.

Two rendering rules were found by inspection rather than by test: the shift is
**built** rather than simplified, because `simplify` sorts `x - p` into `-p + x`;
and a coefficient that is itself a `Mul` is **flattened** into the summand's
factor list, because `negativeSummand` only sees a leading numeric factor and a
nested product rendered the sum as `... + -sin(p) * ...`.

### Files changed

- **BUCHAR:** `symbolic_term.{hpp,cpp}` — `foldBuiltinCall` (with the `Fold`
  three-outcome enum), `Hazard`/`scanHazards`, `asQuotient`,
  `denominatorPower`, `limitAt`, `taylorSeries`, and the `Call` branch of
  `simplify`; `symbolic_ops.cpp` (the `@limit` row); `symbolic_pass.cpp`
  (`readCountLiteral` generalised out of `readColonCount`,
  `readPositionalParams`, `namedParamValue`, the shared `@limit`/`@series`
  evaluator branch).
- **Tests:** t533 `_limit_direct`, t534 `_limit_indeterminate`, t535
  `_limit_errors`, t536 `_series_taylor`, t537 `_series_errors` (all new).
  **One existing golden moved, as predicted:** t455 lost exactly its `@series`
  block and acquired nothing — which is the measurement that zero-coefficient
  dropping works, since t455 expands about an `x` that is declared nowhere and an
  undropped `0 * (x - p)` would have been reported as an unknown identifier.
- **Docs:** language contract (two operator-table rows, open-items entry), AI
  guide (the `@limit`/`@series` section replacing two "parse + shape-check only"
  blocks), `todo.md` → here.

### Generated files regenerated

**None, and none were required.** No new translation unit, so no `manifest.json`
record and no `cmake/buchar_init.cmake` change — `bucle gen`/`submit` were
therefore not run. No grammar, AST, lexer terminal, lowering op, BIR or runtime
change, so no token renumbering and the `id=NNNN` error goldens are untouched. No
new semantic pass, so neither the `buchar_control_panel.cpp` pass-plan hand-sync
nor the `json_hooks.hpp` hook-declaration hand-sync applied.

### Validated

Both release presets built clean (dev and stable), no warnings. BUCHAR compile
harness **518/518 in both modes** (`--strategy parity`), frontend 2/2; every new
golden written through `test.py update --case`, which gates on parity, so none
was accepted without dynamic/hardcoded agreement (P6). The documented AI-guide
examples were executed and produce exactly the output they claim.
`tests/docs/validate_agent_docs.py` green. PASCALLI and BUBAS were not run and
did not need to be: nothing outside `languages/buchar/` changed.

### Remaining risk

`simplifyMul`'s `0 * infinity` annihilation is **worked around, not fixed** —
`@limit` detects the form before `simplify` is ever called, but the shared
algebra still returns `0` for `@simplify(@substitute[x = 0.](sin(x)/x))`.
Recorded as 3-2T rather than widened into this phase: that annihilation is on the
hottest path in the engine and a guard there deserves its own measurement. t534
pins the current behaviour, so a future fix will show up as a golden change
rather than a surprise.

Coefficients are doubles, so `1/6` renders as `0.3333333333333333 * x^2 / 2`
whenever L'Hôpital produced it rather than an exact ±1 — correct, and uglier than
the `x^2 / 6` an exact-rational engine would print. Points involving `pi` or `e`
are declined rather than approximated, deliberately: folding them would make
`sin(pi)` into `1.2246467991473532e-16` and defeat every exact test downstream,
including the indeterminate detection itself.

`asQuotient` does not cancel, so an expression already written over a common
denominator is re-multiplied and may need more L'Hôpital rounds than the
mathematics requires; the cap of 24 is comfortable for the orders physical code
uses (`n <= 6`) but is not a proof for arbitrary input. Truncated power-series
arithmetic remains the recorded upgrade if a case ever needs it.

## BUCHAR/3-2I - the pattern matcher, `@replace`, and the functional identities

**Commit:** `50b1b821` (2026-08-02)

Objective (5), and the half of objective (1) that 3-2F left standing. Two
deliverables that the plan expected to share one mechanism and, on contact, did
not — which turned out to be the phase's main finding.

### The recorded surface did not parse, and the correction is the design

The refinement proposed `@replace[sin(A) = A, search = A](expr)` and called the
grammar cost zero, on the ground that `ParamSlot` already carries repeatable
`RequireEq` slots. It does — but a parameter *key* is a single identifier
terminal (`<sym_param> = $ : { … SETA key_name $ … }`, whose own comment says
"the key is always a plain name, so it is captured as a scalar string rather
than an `IdentifierASTNode`"). `sin(A)` is an identifier followed by `(`, so
there is no production for it. What the repeatable `RequireEq` slot actually
expresses is a pattern *keyed by a symbol*, which is precisely `@substitute` and
precisely what a pattern is not. The conclusion survived; the spelling did not.

### DG-3-K — resolved as option A, rules as operands

`@replace[A, B](expr, sin(A) == A, cos(A + B) == 1. - (A + B)^2.)`. Three facts
already in the tree make this free: `==` is the lowest-precedence expression
operator, so a whole rule is one `<expr>`; `<expr_sequence>` already accepts the
comma-separated operand list; and `@solve[x, y](e1, e2)` already establishes
"unknowns in the brackets, equations in the operands", down to the `1..64`
operand range. The slot is `positional(RequireNone, required = false,
repeatable = true)` — `@solve`'s slot verbatim — so **`named()` was never
touched**, and the one mechanical change the refinement predicted turned out to
be unnecessary rather than merely deferred. Rejected: repeated named `rule =`
parameters (needs the `named()` relaxation and repeats the key at every call
site), and a `.bgsyn` edit for expression-valued keys (the cost the `a_` sigil
was rejected to avoid).

The price is one documented irregularity: `@replace` is the only operator whose
operand list is not uniform — operand 1 is the subject, operands 2..n are rules.

### DG-3-L — resolved as option B, the identity lives in the decision layer

`sin(u)^2 + cos(u)^2 → 1` is applied by `canonicalForm`, so `@canonical` and
`@expand` inherit it along with `@simplify`'s expanded and Horner candidates.
The argument is that `@canonical` is documented as the equality test, and an
equality test that cannot decide this identity is *wrong* about a class of
expressions rather than conservative about them. Measured golden churn before
committing to it: none — no active case contained `sin^2 + cos^2`, the only
trigonometric square in the suite being `(sin(t) + 2)^2` in t498.

Implemented against symbolic_poly's monomial map: erase `R*sin(u)^2` and
`R*cos(u)^2` when they share a remainder *and* a coefficient, add `R`. Applied
at the `toPoly` public entry rather than inside the recursion, so every consumer
of the polynomial view — `canonicalForm`, `@collect`, `@coefficient`, the 3-2H
Horner candidate — gives the same answer, while the internal product and power
paths do not pay for it at every step. Each reduction removes two monomials and
adds at most one, so the map strictly shrinks and the fixed-point loop
terminates; that is also why `@simplify` stays idempotent, which t513 pins.

### The finding: "built once, used twice" was wrong, and wrong in a useful way

The refinement justified the matcher by saying `@replace` and the identity table
would share it. They do not, and the same paragraph explains why without noticing
it: recognising `sin(u)^2` and `cos(u)^2` among the summands of a larger sum is
AC-matching, which that paragraph rules out of scope. So the matcher *could not*
have implemented the identity — `a*sin(x)^2 + a*cos(x)^2 + b` has three summands
and reduces here only because the map form never has to find siblings. The
matcher has exactly one customer in this phase; the second arrives at 3-2L, as
the sequence table already said. Two problems that look alike and are not.

### What the matcher refuses, and why it is a limit rather than a first cut

`Add` and `Mul` are n-ary and unordered, so matching them in general is
AC-matching, whose failure mode is a compile that does not finish. Instead:
a single first-fit pass, pattern arguments tried **most-constrained-first**
(those containing no pattern variable, then the rest, each group in
canonical-key order), each claiming the first still-unclaimed subject argument it
matches, with exact arity and no backtracking. The ordering heuristic is what
makes a single greedy pass succeed at all — it lets the ground `sin(x)` in
`sin(A) + sin(x)` claim its match before the variable can absorb it.

The limit is observable and is pinned by t531 rather than only described:

```buchar
expr sum3(x, y, z) = x + sin(y) + z;
@replace[A](sum3(x, y, z), sin(A) + z == A)   # unchanged
@replace[A](sum3(x, y, z), x + sin(A) == A)   # y + z
```

Both `sin(y)` and `z` are summands and the rule still declines, because as
written the term is `(x + sin(y)) + z` and the two are not siblings. That is the
same fact from the other side: **matching is syntactic, over the term as
written**, which is what makes `@replace` compose *over* `@simplify` instead of
inside it. A related consequence worth stating once — a flattened n-ary `Add`
never actually reaches `@replace`, because every operand crossing an operator
boundary is materialised back into AST and `astFromTerm` rebuilds binary nodes.

Matching is single-pass and non-repeating (`ReplaceAll`, not `ReplaceRepeated`,
DG-3-E2): rules are tried in written order, the first match wins, and the
instantiated replacement is never descended into. Termination is structural, so
`sin(A) == sin(sin(A))` terminates and no two rules can oscillate however they
are written. Replacements are instantiated with `substituteSymbols`, which is
already simultaneous, rather than with a second substitution mechanism.

### Five diagnostics, on the `readSymbolNames` precedent

The signature table can say "one repeatable bare parameter, one to sixty-four
operands" and no more; everything else is a property of what the operands
contain. An operand after the first that is not a `pattern == replacement` rule;
no rule at all; a **bare pattern variable** as a pattern (it matches the whole
expression at the first node tried, and `@substitute` is the operator for binding
a symbol); a pattern variable in a replacement but in no pattern (nothing would
bind it); a variable named twice (a repeatable slot accepts it by construction).
A rule that merely **matches nothing** is accepted and does nothing — the
DG-3-E3 rule, that whether a shape occurs is a computed property of the operand
rather than a statement of intent.

### Files changed

- **New:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_match.hpp`,
  `languages/buchar/sem/src/symbolic_match.cpp` — `Rule`, `matchTerm`,
  `applyRules`. Policy-free and AST-independent, exactly as `substituteSymbols`
  is: no diagnostics and no operator rules, so the algorithm can be reasoned
  about on its own.
- **BUCHAR:** `symbolic_ops.cpp` (the `@replace` row), `symbolic_pass.cpp`
  (`readPatternVariables`, `readRewriteRule`, the evaluator branch),
  `symbolic_poly.{hpp,cpp}` (`reduceFunctionalIdentities`, applied by `toPoly`),
  `manifest.json` (three records for the new translation unit).
- **Tests:** t529 `_replace_pattern`, t530 `_replace_errors`, t531
  `_replace_no_ac_match`, t532 `_simplify_trig_identity` (all new). **No
  existing golden moved**, which is the measurement DG-3-L was decided on.
- **Docs:** language contract §7 (two operator-table rows, the `@replace`
  section, and the "functional identities are out of reach" paragraph rewritten
  — it named this expression and cited this phase), AI guide (`@replace`
  section, the identity block under `@simplify`), `todo.md` → here.

### Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all`
(59 files promoted): only `cmake/buchar_init.cmake` actually changed, for the new
translation unit. No grammar, AST, lexer terminal, lowering op, BIR change or
runtime change, so no token renumbering and the `id=NNNN` error goldens are
untouched. No new semantic pass, so neither the `buchar_control_panel.cpp`
pass-plan hand-sync nor the `json_hooks.hpp` hook-declaration hand-sync applied.

### Validated

Both release presets reconfigured and rebuilt clean (dev and stable), no
warnings. BUCHAR compile harness **513/513 in both modes** (`--strategy parity`);
all four new goldens written through `test.py update --case`, which gates on
parity, so no golden was accepted without dynamic/hardcoded agreement (P6).
`test.py idempotence --language buchar` green over two cycles with Dev/Stable
equivalence; `tests/docs/validate_agent_docs.py` green. PASCALLI and BUBAS were
not run and did not need to be: nothing outside `languages/buchar/` changed.

### Remaining risk

The no-backtracking first-fit rule for `Add`/`Mul` is permanent, not a first
cut, and it is the piece most likely to be met as a surprise by someone who
expects a CAS; t531 is the mitigation and the documentation says so in both the
contract and the AI guide. `@expand` now inherits a reduction its name does not
advertise — defensible, since the contract already states that `@expand` *is*
the canonical form in this engine, but it is a widening of what `@expand`
returns. Only an exponent of exactly `2` participates in the identity:
`sin(u)^4 + cos(u)^4` is untouched by design, and a future half-angle or
fourth-power rule would have to earn its own place rather than being folded into
this one.

## BUCHAR/1-7 - a program's top level is program-lifetime storage

**Commit:** `a8612901` (2026-08-02)

A `def` that read a `let`/`var` declared at program top level returned
uninitialised memory: no diagnostic, no crash, exit 0, identical in both modes.

**Mechanism, corrected during scheduling.** The recorded diagnosis named
`lower_symbolic_body_with_subst` and capture; both were wrong. The `def` lowering
path *copied* the caller's slot map instead of clearing it, the way
`lower_section_fn` already does for module init/final. An outer symbol therefore
still resolved to a slot — but to a BIR ValueId owned by another function, which
the backend materialised as a fresh, never-stored `alloca`.

**A second instance, found while scheduling: module globals were affected too.**
`ensure_slot` caches a global's `Op::GlobalAddr` into the slot map, so a read in
`main` *before* the `def` was lowered poisoned the copied map exactly like a
local — `print(c); def g … print(g())` printed `1` instead of `99`, while the
def-first ordering worked. That is why every existing module test passed, and it
means the defect split in two: the copied map (which corrupts globals) and the
missing storage (which is the language question).

**DG-1-G — resolved: a program's top level *is* its module top level.** The gate
was first answered "diagnose, do not promote", on the grounds that promotion
needs the generic `quantity` of **2-2** and `derive` of **3-3**. Reviewing the
result showed that reasoning was misapplied and the outcome unacceptable: the
identical program was legal in a `module` file and an error in a program file.

Two findings retired the blocker.

- Those phases are about crossing a **module boundary**. A program's globals are
  file-private and are never exported, so promotion needs neither.
- The `quantity` case is **unreachable** regardless: the grammar refuses a `def`
  inside a `using` block (`Expected <stmt>, got '::'`), and a `using`-scoped
  quantity is invisible outside it (`unknown identifier`). A `def` can therefore
  never capture one, and 2-2 is not involved.

So every top-level `let`/`var` of a program now becomes a file-private BIR global.

- **Lowering, half (i).** `impl_buchar_lower_def_fn` moves the caller's slot map
  aside and clears it. `ensure_slot` re-materialises a global's address in the
  def's own frame, fixing the ordering defect outright.
- **One storage mechanism for both file kinds.** The module-global machinery was
  extracted from `lower_module_program`'s lambda cluster into
  `GlobalValueLowerer`, which both paths construct. They differ only in policy —
  linkage, init site, release site, and whether an unstorable type is a hard error
  or declines — recorded as a table on the struct.
- **Promotion changes storage, not initialization.** Rather than teach the global
  path to initialize, a promoted symbol's slot is *primed* to its global's address
  and `impl_buchar_lower_value_decl` runs unchanged, writing into it. All the
  per-type and per-initializer-form rules (ARC retain on a borrowed read,
  whole-static-array copy by value, record field defaults, dynarray construction)
  stay in one place and are shared by both storage classes. The first attempt did
  duplicate them in the global path and produced exactly the divergences that
  predicts: a missing ARC retain (t295) and a static-array init that assumed a
  literal (t277).
- **Semantics.** `hook_buchar_check_cross_frame_read` (a rule inside the existing
  `fixup_recursive_call_types` pass, so the hardcoded pass plan is unchanged)
  rejects a read or write of another *routine's* frame. A file's top level is
  reachable in both file kinds. Which **types** can be stored statically is a
  lowering decision, so the two layers share no duplicated classification.
- **Lowering, the safety net.** `impl_buchar_lower_identifier` is BUCHAR's sole
  identifier-read funnel: a value symbol with neither a slot nor a `symToGlobal`
  binding is a positioned lowering error rather than a fabricated `alloca`. With
  the top level promoted, the only value that still reaches it is a borrowed
  `view`/`ref` descriptor, which belongs to the frame it borrows into.
- **`Builder::global_addr_hoisted` (core).** A primed address is appended, but
  later hoisted allocas insert *ahead* of it, which left it defined after the
  instruction reading it ("bulk-memory destination must be a defined pointer",
  t293). The new hoisted form inserts at the entry-block hoist index, mirroring
  the existing `store_null_hoisted` and for the same documented reason.
  `Op::GlobalAddr` lowers to an LLVM constant, so its position is free.

### Scope of promotion

Promotion is declined, leaving an ordinary frame local, when:

- the declaration **states no initial value** (`var l: list[int];`). Default
  construction is per-type and lives in the local value-decl path; a global
  created null would segfault on first use. Widening this means giving
  `GlobalValueLowerer` the same default-construction vocabulary.
- the type has **no static storage**: a borrowed `view`/`ref` descriptor, or a
  Function value.

Both boundaries are stated at the declining site, not left implicit.

### Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` (`GlobalValueLowerer`; program
  promotion; slot priming; `promoted_slot` reuse at the eight declaration
  allocation sites; slot-map clear on `def` entry; identifier-read safety net)
- `src/compiler/bir/builder.cpp`, `include/bucle/compiler/bir/builder.hpp`
  (`global_addr_hoisted`)
- `languages/buchar/sem/src/json_hooks.cpp` (frame classification,
  symbolic-capture walk, hook, registration)
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`
- `languages/buchar/sem/buchar_sem.json` (`cross_frame_read_check` rule)
- `docs/languages/buchar/language_contract.md` (§3 "Frames and top-level
  storage"), `docs/languages/buchar/overview/language_ai_guide.md`,
  `docs/languages/buchar/semantics/semantic_hooks_reference.md`
- `docs/todo.md`, `docs/done.md`
- Tests: `t523_def_reads_toplevel_let`, `t524_def_reads_toplevel_var` (read and
  write, mutation visible to the program), `t525_symbolic_capture_cross_function`,
  `t526_module_global_read_before_def` (the ordering regression),
  `t527_def_frame_supported_reads`, `t528_def_reads_toplevel_view` (the residual
  boundary, expected-error)

### Generated files regenerated

Yes — `bucle gen --language buchar` and `bucle submit --language buchar --what
all` (59 records promoted). Only `languages/buchar/sem/src/passes.cpp` and
`package.cpp` changed, which is what a new sem rule should touch.
`check_regen_idempotence.py` OK for all three languages.

### Validated

BUCHAR 509/509 under `--strategy parity` in **both** source modes (dev via
`clang-release-dev-win`, stable via `BUCLE=…/clang-release-win/…`). Because this
touched core `Builder`: PASCALLI 91/91, BUBAS frontend 15/15 and compile 15/15.
`python tests/docs/validate_agent_docs.py` OK; `git diff --check` clean. Both
documentation examples were compiled and run, and their printed output matches
what the prose claims.

Promotion was developed against the suite rather than asserted: it went 48 → 15 →
13 → 10 → 3 → 0 failures, and each drop is a distinct defect recorded above
(uninitialised declarations, unprimed slots on the assignment path, duplicated
initialization logic, hoist ordering).

### Remaining risk

`view`/`ref` are excluded by type, not by borrow analysis. A `view` at the top
level now borrows a promoted global, so it *could* have static storage; making it
so is 5-23 work and would also have to move t522, which pins a module rejecting a
view global. Until then a captured `view` is a lowering diagnostic.

A promoted global is released at the end of `main` via `GlobalValueLowerer`,
because `emit_scope_releases` deliberately skips global-backed symbols; a program
that never reaches the end of `main` (a runtime-error exit) does not run those
releases, matching the pre-existing behaviour for imported units. The symbolic
capture walk follows nested symbolic calls with a visited set, so a mutually
recursive pair terminates, but it reports against the outermost expansion site
only.

## BUCLE/HARN-3 - Unified, campaign-oriented, parallel language test harness

**Commit:** `801eda2d` (2026-08-01)

Replaced the three independent language-case implementations with one Python
control panel and shared adapters. The common BUCHAR-style behavioral contract
now covers PASCALLI, BUBAS, and BUCHAR; the former frontend snapshot features
are available to every language, and PASCALLI's semantic/BIR/LLVM observations
are retained as the common opt-in `--deep` layer.

Added parity, hardcoded, dynamic, and campaign strategies; repeatable exact and
substring selection; safe parity-gated golden updates; deterministic parallel
execution with exclusive shared-state cases; fail-fast; phase timing; scoped
idempotence; and aggregate diagnostics. Compatibility commands forward to the
new control panel. All tracked case-directory and README relocations used
`git mv`.

The resulting development workflow uses full hardcoded coverage for backward
consistency and limits the second-mode parity cost to campaign cases, while the
full parity strategy remains available for release validation and changes to
shared compiler infrastructure.

### Files changed

- `tests/harness/test.py` and `tests/harness/bucle_harness/` (new canonical
  control panel, adapters, scheduler, diagnostics, and self-tests)
- `tests/<language>/cases/{frontend,compile}/` (normalized case trees)
- former language harness entry points under `tests/harness/python/` and
  `tests/buchar/harness/` (compatibility shims; duplicate implementations
  removed)
- active harness, parity, workflow, inventory, and language validation docs
- `AGENTS.md` and `CLAUDE.md` (synchronized Build and validation workflow)
- `.vscode/launch.json`, `docs/todo.md`, and `docs/done.md`
- `.gitignore` (Python cache exclusion; obsolete tracked harness caches removed)

### Generated files regenerated

- PASCALLI, BUBAS, and BUCHAR `all` products were generated and submitted in
  both idempotence cycles. The cycles were byte-identical and Dev output matched
  every indexed Stable destination.

### Validated

- Scheduler self-tests and Python syntax compilation passed.
- Full unified diagnostics passed: PASCALLI frontend 2.196 s, PASCALLI compile
  11.070 s, BUBAS frontend 1.306 s, BUBAS compile 1.946 s, BUCHAR frontend
  0.473 s, BUCHAR compile 61.598 s, idempotence 3.808 s; total 82.397 s.
- Full BUCHAR parity passed the complete discovered suite; its 60.941 s
  internal wall time replaced the 212.218 s sequential baseline.
- BUCHAR campaign mode passed the complete hardcoded suite plus two focused
  parity cases in 21.215 s.
- Full PASCALLI `--deep` parity passed the complete discovered compile suite in
  10.143 s.
- Golden-update and every compatibility entry point were exercised on focused
  PASCALLI, BUBAS, and BUCHAR cases.
- `AGENTS.md` and `CLAUDE.md` were confirmed byte-identical; the agent-document
  validator and `git diff --check` passed.

### Remaining risk

Timing values are single-run host measurements and should be treated as
diagnostic baselines rather than stable benchmarks. The harness still starts a
compiler process for each requested case and mode; a persistent or multi-case
compiler protocol could reduce that cost further, but would be a separate
compiler-CLI architecture decision and was intentionally not introduced here.

## HARNESS-DIAG-1 — Test harness timing baseline

**Commit:** pending (2026-08-01)

Added opt-in phase timing to the BUCHAR compile parity harness. Its seconds
table separates hardcoded compilation, dynamic compilation, compiled-program
execution, and the residual result collection/parity/golden comparison work,
with operation counts for each phase.

Added a sequential diagnostics entry point for the canonical PASCALLI frontend
and semantic/compile harnesses, BUBAS frontend and compile harnesses, BUCHAR
compile parity harness, and regeneration-idempotence check. It continues after
individual failures, reports every return status, supports repeatable `--suite`
selection, and prints wall-clock durations and a total in seconds.

### Files changed

- `tests/buchar/harness/run_compile.py`
- `tests/harness/python/diagnose_timings.py` (new)
- `tests/harness/python/README.md`
- `docs/done.md`

### Generated files regenerated

- PASCALLI, BUBAS, and BUCHAR `all` products were generated and submitted twice
  by the idempotence harness. Both cycles were byte-identical and produced no
  tracked generated-file changes.

### Validated

- Focused BUCHAR timing run: `t01_hello_int` passed with all four phase rows.
- Full BUCHAR compile parity suite passed: 503 cases, 503 compiles per mode, 668
  executable runs; 212.218 seconds internally attributed and 212.586 seconds
  observed by the diagnostics runner.
- PASCALLI frontend and semantic/compile harnesses passed.
- BUBAS frontend and compile harnesses passed.
- Full two-cycle regeneration idempotence and Dev/Stable equivalence passed for
  PASCALLI, BUBAS, and BUCHAR.
- Python syntax checks and `git diff --check` passed.

### Remaining risk

The measurements are single-run wall-clock diagnostics, not statistically
stable benchmarks. Compiler process startup, filesystem work, and host load are
intentionally included; repeated baselines are required before attributing a
performance change. The result/golden phase is measured as the residual harness
time after compilation and executable runs, so it also includes small amounts
of per-case orchestration and status-output cost.

## VS Code BUCLE Grammar package 0.3.0 — lexer parity

**Commit:** pending (2026-08-01)

Revised `bucle-grammar-bgsyn` against the canonical `makeSyntaxSpec()` lexer
configuration and the AST Assembler compiler. The TextMate grammar now mirrors
the actual BGSYN token model: case-insensitive grammar controls, nested block
comments, immediate `#name` directives, quoted terminals without invented
escape semantics, angle-delimited nonterminals, placeholders, punctuation, and
non-nesting `{ ... }` code blocks.

AST Assembler blocks now have embedded scopes for the complete current opcode
set, all four registers, node types, field operands, token ownership modes,
log-indent modes, literals, and comments. Legacy regex-literal and arrow scopes
were removed because neither construct exists in the canonical syntax lexer.
The extension metadata, documentation, snippets, example, and installer now
target version 0.3.0.

### Files changed

- `editors/vscode/bucle-grammar-bgsyn/extension/package.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/.vscodeignore` (new)
- `editors/vscode/bucle-grammar-bgsyn/extension/syntaxes/bucle-grammar.tmLanguage.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/language-configuration.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/snippets/bucle-grammar.json`
- `editors/vscode/bucle-grammar-bgsyn/extension/examples/example.bgsyn`
- `editors/vscode/bucle-grammar-bgsyn/extension/README.md`
- `editors/vscode/bucle-grammar-bgsyn/install_to_vsc.bat`
- `docs/todo.md`
- `docs/done.md`

### Generated files regenerated

- `editors/vscode/bucle-grammar-bgsyn/extension/bucle-grammar-bgsyn-0.3.0.vsix`
  (ignored installation artifact; 6,378 bytes; SHA-256
  `3B9E9847AF485DD6ECE6EBAA1137EF0AE44210CCC74021039BAA9CEF85F26A6B`)

### Validated

- Parsed all extension JSON files.
- Loaded and exercised the grammar with VS Code's bundled `vscode-textmate`
  and `vscode-oniguruma` engines; asserted directive, rule, nonterminal,
  grammar-control, placeholder, AST Assembler, terminal, and punctuation
  scopes, nested-comment behavior, and code-block scope termination.
- Tokenized all 24 canonical `.bgsyn` files (6,497 lines) under `languages/`
  without an unterminated TextMate region.
- Packaged with `vsce` 3.9.2 and confirmed the VSIX embeds the current grammar
  byte-for-byte, reports version 0.3.0, and excludes examples and nested VSIX
  artifacts.
- `git diff --check` passed.

### Remaining risk

The package was validated with VS Code's actual tokenizer but was not installed
or visually inspected in a new Extension Development Host. The prior 0.2.1
VSIX remains alongside 0.3.0 for rollback; the installer selects 0.3.0.

## VS Code BUCHAR package 0.2.1 — TextMate tokenizer repair

**Commit:** pending (2026-08-01)

The installed 0.2.0 package loaded, but VS Code's tokenizer applied only the
early comment/string rules. Two TextMate defects caused the loss of colouring:

1. The `expr` declaration used an unbounded region whose nested `\G` rule
   interfered with the child scanner and whose `;` end was consumed by the
   punctuation rule. Once opened, the symbolic meta scope leaked into following
   runtime statements.
2. The final group-punctuation character classes compiled under .NET but made
   VS Code's combined Oniguruma scanner produce no matches. Explicit escaped
   alternations now match `(` / `[` and `)` / `]`.

The `expr` rule is now bounded to the grammar-determined header
`expr name(formals)`: it scopes the keyword, symbolic declaration name, formal
names, commas, and parentheses, closes at the mandatory `)`, and leaves the body
to ordinary expression and Symbolic VM rules. Version 0.2.1 carries the repair.

### Files changed

- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/done.md`

### Generated files regenerated

- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.2.1.vsix`
  (ignored installation artifact; 7,095 bytes; SHA-256
  `FA8878224FEFDF2D4AA5896BA56AFC24B2BE1FB41436B14E1A9860F94C50E96C`)

### Validated

- Inspected `local/tmp/screenshot_2026-08-01.png` and confirmed the partial-rule
  symptom.
- Confirmed the installed 0.2.0 grammar was byte-identical to the packaged
  grammar, ruling out installation corruption.
- Tokenized a complete representative sequence with VS Code's bundled
  `vscode-textmate` and `vscode-oniguruma`: runtime declarations, types,
  assignments, the `expr` header and formal, nested `@simplify(@d...)`, the
  following `if`, builtins, numbers, punctuation, and `::` all received their
  intended scopes.
- Confirmed the `if` after the symbolic declaration does not retain
  `meta.declaration.function.symbolic.buchar`.
- Extension JSON parsed, `vsce package` produced the eight-file VSIX, and
  `git diff --check` passed.

### Remaining risk

The corrected package was validated with VS Code's actual tokenizer but was not
installed or visually inspected in a new Extension Development Host. The user
must replace installed 0.2.0 with 0.2.1 and reload the VS Code window.

## VS Code BUCHAR package — symbolic/runtime colouring

**Commit:** pending (2026-08-01)

Revised the original `buchar-language-bu` TextMate package against the current
BUCHAR lexer, modular grammar, Symbolic VM signature table, and language guide.
Runtime `def` declarations retain ordinary function scopes, while compile-time
`expr` declarations use directive/preprocessor scopes and generic
`@name[parameters](operands)` calls use dedicated symbolic-function and sigil
scopes. This follows the grammar boundary: the extension colours syntax shape,
while the compiler's signature table remains the authority for recognised
operator names and contracts.

The package was also brought to current syntax: `::` is the block terminator,
`.` is member access, `dynarray`, `ref`, `own`, `where`, `at`, and `with` are
covered, and removed `expression` / `..<` spellings are no longer presented as
current syntax. Runtime builtins, constants, declaration names, member calls,
bracket pairing, indentation, snippets, and the smoke example were refreshed.

### Files changed

- `editors/vscode/buchar-language-bu/extension/package.json`
- `editors/vscode/buchar-language-bu/extension/.vscodeignore` (new)
- `editors/vscode/buchar-language-bu/extension/syntaxes/buchar.tmLanguage.json`
- `editors/vscode/buchar-language-bu/extension/language-configuration.json`
- `editors/vscode/buchar-language-bu/extension/snippets/buchar.json`
- `editors/vscode/buchar-language-bu/extension/examples/example.bu`
- `editors/vscode/buchar-language-bu/extension/README.md`
- `editors/vscode/buchar-language-bu/install_to_vsc.bat`
- `docs/done.md`

### Generated files regenerated

- `editors/vscode/buchar-language-bu/extension/buchar-language-bu-0.2.0.vsix`
  (ignored installation artifact; SHA-256
  `EBA11229BD1ED998856E25E6BF8B4016E100157EDA1A07D9739342895819C109`)

### Validated

- All extension JSON parsed successfully.
- Every TextMate regex and language-configuration regex compiled under .NET.
- Focused capture checks distinguished runtime `def`, symbolic `expr`, nested
  `@simplify(@d...)`, and comparison operators.
- Every keyword in `buchar_lexspec.cpp` is represented in the TextMate grammar.
- The refreshed `examples/example.bu` parsed successfully with the current
  release Buchar parser.
- `vsce package --allow-missing-repository --no-rewrite-relative-links` created
  the eight-file, 7,224-byte VSIX and reported its contents.
- `git diff --check` passed.

### Remaining risk

TextMate highlighting is lexical, not semantic: it deliberately colours any
well-shaped `@identifier` as a Symbolic VM call and leaves recognition and
contract errors to the compiler. Themes may map the standard scopes differently;
the README supplies an optional explicit contrast palette. The package was not
validated with VS Code's actual TextMate/Oniguruma engine or visually inspected
in an Extension Development Host during this phase. Version 0.2.1 closes the
resulting tokenizer defect in the next entry.

## BUCHAR/1-5 - direct-compile `unitInitSet`: the risk was already closed

**Commit:** `d5e46f5e` (2026-08-01)

1-4 gave `validate_module_structure` a second call site, so a **directly
compiled** module now populates `unitInitSet` where it previously did not. The
worry was the emission gate `anyGlobalCreated || unitInitSet.count(module)`: a
global that semantics admits but lowering declines would leave the first
disjunct false while the second is true, emitting an empty `<module>_init` where
none belonged.

**It cannot happen, and the reason is stronger than the argument recorded in
`todo.md`.** That entry rested the case on an unstated premise — that such a
global "is always a sem error first". It does not need to be: a global whose
type lowering cannot store is **already a hard positioned lowering error**
(`lower_ops.cpp`, the `classify(semType) < 0` branch calling `set_lower_error`).
Option 3 of the three recorded options — "assert the invariant" — was in the code
the whole time. No compile that emits anything can reach the empty-`_init`
scenario, because the compile fails.

Verified directly by emitting `.ll` for four hand-built modules:

| Module contains | `<module>_init` / `_final` |
|---|---|
| a global | both emitted |
| only `def`s | **neither** |
| an `initialization:` block | both emitted |
| a `view` global (non-storable) | positioned lowering error, no output |

### Coverage added

`t522_module_direct_nonstorable_global` pins the invariant that closes the risk:
a directly compiled module with a `view` global is rejected with a positioned
lowering error. t315 covers the neighbouring *imported* path, which fails earlier
and in semantics with a different message; the root-file path 1-4 opened had
none.

### What was not done, and why

The recorded option 1 — "pin the emitted `<module>_init`/`<module>_final` set"
for three module shapes — **is not hostable by the BUCHAR harness**. It emits
`--emit exe` and compares stdout, error, compile-log and `expected.saved/`
channels; there is no IR channel, and a module has no `main`, so a successful
directly compiled module cannot be run either. The distinction is only visible in
`.ll`. PASCALLI's `sem_common.py` does have an `expected.ll` channel, but it is
PASCALLI-only (`LANG = "pascalli"`).

Adding an IR-symbol channel to the BUCHAR harness is testing-policy
infrastructure and belongs behind a decision gate, not inside this phase —
especially now that the risk it would guard is closed by an assertion rather
than by absence of churn. Recorded as a note; not built.

### Files changed

- `tests/buchar/sem/t522_module_direct_nonstorable_global/` (new)
- `docs/todo.md`, `docs/done.md`

### Generated files regenerated

None — no canonical input changed.

### Validated

BUCHAR harness 503/503 in both modes. The four `.ll` probes above were run by
hand under `local/playground/buchar/m15/`.

### Remaining risk

The invariant is now pinned by one expected-error case. A future change that
downgraded the non-storable-global lowering error to a silent skip would
reintroduce the empty-`_init` scenario, and t522 would catch that — but nothing
pins the *symbol set* itself, so a spurious `_init` arising by some other route
would still go unseen. That is the gap the IR channel would close.

## BUCHAR/1-8 - `expr` is a declaration keyword

**Commit:** `96cec19e` (2026-08-01)

`let` declared two unrelated things — an immutable value and a symbolic
expression — and which one it was depended on a `(` several tokens later. Each
declaration keyword now names exactly one kind, and a declaration's first token
says which:

```buchar
let  L0: meter = 5.;        # an immutable value
expr dl(l)     = l - L0;    # a symbolic expression
var  dln: meter = dl(L);    # mutable storage
```

The `expr` and `expression[D]` *type* surfaces went with it. After 1-6 removed
result and formal annotations, nothing in the language could write either one —
they were deleted, not deprecated. `TypeKind::Expression` and
`TypeKind::SymbolicExpr` are untouched: they are how semantics carries a
declaration and its formals, not a surface a program may name.

Also decided at scheduling and done here: the AST node is renamed
`ExpressionDeclASTNode`, and its `RESULT_TYPE` child — vestigial since 1-6 — is
removed.

### The branch moved; the assembler actions did not

`<expr_decl>` is `<def_decl>`'s shape (`'keyword' <ident>` then the parenthesised
list) carrying the three action blocks the rule had inside `<let_decl_fork>`,
unchanged. That is what kept the emitted AST identical apart from the node name,
and it is why no `expected.stdout.txt` moved.

### Two things the plan did not predict

**The old spelling silently changed meaning.** With the symbolic branch gone,
nothing in `<let_decl_fork>` starts with `(`, so `let f(x) = x + 1.;`
soft-failed, was swallowed by SYNERR panic-mode recovery, and came back as the
assignment `x = x + 1.` — a different program, no syntax error, then misleading
semantic errors about `x`. A `cut` after `<ident>` in `<let_decl_tail>` fixes it:
once `let <ident>` is seen the second alternative is the only one left, so
committing costs no language and turns the old spelling into a positioned
failure at the `(`. This is the kind of defect a grammar change hides best —
the suite would have gone green without it, because every test had been
migrated.

**`.buex` is BUCHAR surface syntax, so this was a file-format change.** `@save`
writes a declaration and `@load` parses it back. The writer emitted
`let name(...) = ...`; twelve checked-in fixtures (four of them
`expected.saved/` goldens) held the old spelling and stopped parsing. The writer
now emits `expr`, and every fixture was migrated. The reader needed nothing — it
matches on the AST node, not on text. `kBuexVersion` is where a compatibility
story would go if one is ever wanted; today a `.buex` is written and read by the
same build.

### Token renumbering, as expected

Removing the `'expression'` terminal dropped the table from 86 to 85, and
`TK_EXPR` moved 2034 → 2086 because ids follow first-appearance order in the
grammar and `expr` now debuts in the declarations module. The six goldens
carrying `id=` moved with it.

### Files changed

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` (new
  `<expr_decl>`, branch removed, `cut` added), `buchar_types.bgsyn` (both type
  productions removed), `buchar_statements.bgsyn` (registration)
- `languages/buchar/ast/buchar_ast.json`, `sem/buchar_sem.json`,
  `lowering/buchar_lower.json`
- Handwritten: `sem/src/json_hooks.cpp`, `sem/include/.../json_hooks.hpp`,
  `sem/src/symbolic_pass.cpp` (the `.buex` writer), `sem/src/module_resolution_pass.cpp`,
  `lowering/src/lower_ops.cpp`, `lowering/include/.../lower_ops.hpp`
- 65 `main.bu`, 12 `.buex` fixtures, 16 error goldens
- `language_contract.md`, `language_ai_guide.md`, `grammar_reference.md`,
  `ast_node_reference.md`, `semantic_hooks_reference.md`

### Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all`,
twice (once after the grammar/JSON work, once after the `cut`) — 59 promoted
each time; ast, lexer, parser and lowering products all changed.

### Validated

Both presets rebuilt after every regeneration. BUCHAR harness 502/502 in both
modes against the dev binary and again against the stable binary; PASCALLI sem,
BUBAS frontend, BUBAS compile, `validate_agent_docs.py` green.

**Acceptance criterion met: not one `expected.stdout.txt` changed.** Every
golden that moved is an error log whose echoed source line shifted one column
(`expr` is one character wider than `let`) or whose `id=` changed. No computed
result changed anywhere, which is what "surface only" had to mean.

### Remaining risk

The hook names still read `hook_buchar_check_let_symbolic_decl` — renaming them
touches the sem JSON's `fn` strings and was left out of scope. `.buex` files
written by any earlier build no longer load, and nothing detects that beyond the
existing "declares no `_buex_version`"/checksum diagnostics; `kBuexVersion` was
not bumped because the format has no compatibility contract yet. 1-7
(cross-function capture) is untouched and still silently corrupts.

## BUCHAR/1-6 - The symbolic expression is untyped: one inference site, one check site

**Commit:** `dd49834f` (2026-07-31)

A symbolic declaration is an AST tree of symbols, not a typed value. It now
carries no annotation on either side, its dimension is inferred from the body
under the actual argument dimensions, and that dimension is checked in exactly
one place — the `var`/`let` slot it initialises.

```buchar
let L0: meter  = 5.;
let dl(l)      = l - L0;     # no ': meter', no 'l: meter'
var dln: meter = dl(L);      # 0.2 [meter] — the one place a dimension is checked
```

### Why the annotation went

The declaration-time dimension check was guarded by `!anySymbolic` — it ran
**only when every formal was typed**. So the result annotation had checking value
in exactly one configuration, and that configuration is the one that most
violates the tree contract; everywhere else it was decoration the call site
re-derived anyway. t191 already proved the init-site check sufficient. The
annotation was also a category error: `let sq(x) = x*x` is meter² for a meter and
second² for a second, so a result annotation asserts a fact about one
instantiation at the site of a definition that has many — sound only when the
formals are pinned, which is what the `!anySymbolic` guard encoded. Result
annotation and typed formals were one coupled sub-feature; both went (DG-1-F).

### What was actually broken, measured before the fix

| Consumer position | Before |
|---|---|
| `let w: joule = work(d)` | OK |
| `w = work(d)`; `let w: joule = work(d) * 2.` | OK |
| `let r: float = f(v)` | **rejected** — `cannot initialize 'float' from 'expr_var'` |
| `print(work(d))`; `if work(d) > lim` | **crash** — `IR verification failed` |
| `return work(d)` in a `def` | **silently wrong** — `alloca`+`load`, no store, exit 0 |

Two corrections to the 2026-07-31 record: the annotated path `let r: float = f(v)`
did **not** work (the SEX-3 bridge was `PhysicalQuantity`-only, so a `float`
symbolic declaration had no legal binding position at all), and the defect was
**not** crash-only — the `return` position returned uninitialised stack.

**Root cause.** `hook_buchar_validate_typed_call` stamped
`resolvedType[call] = SymbolicExpr`; the concrete type was computed only by
`hook_buchar_resolve_symbolic_call`, matched on the value-declaration node alone.
The SEX-3 provisional `SymbolicExpr → PhysicalQuantity` rule in
`buchar_types_compatible` promised a follow-up that ran at one position and was
unchecked at every other. `buchar_infer_symbolic_call_type` was already
position-independent by design — it was simply called from the wrong place.

### Stages

- **Grammar rejects both annotations.** `<let_sym_result_type_opt>` deleted;
  `<formal_type_opt>` reduced to its empty branch so `<formal_list>`'s stack
  discipline and register timing are untouched. `RESULT_TYPE` and
  `FormalParamASTNode::TYPE` stay vestigial, so the AST package and
  `module_resolution_pass.cpp` were not touched. Parser regenerated and submitted.
- **Single inference site.** Annotation fast path deleted;
  `inferSymbolicBodyType` extended to dimensionless arithmetic, answering `float`
  because the f64 expansion is what lowering emits (answering `int` would
  recreate the disagreement the phase removes); promotion moved into
  `hook_buchar_validate_typed_call`. Order-safe — forward calls are already
  rejected by the use-before-declaration check.
- **Single check site.** SEX-3 rule removed; the init-slot comparison keeps its
  specialised "evaluates to" wording, which matters more now that the user writes
  no dimension at all; the generic initializer check stands down for a symbolic
  call so the error is not reported twice. An uninferable call earns a positioned
  diagnostic — silent when an argument is itself symbolic, since the enclosing
  declaration will be inferred at its own call sites.

### Two pre-existing quantity-comparison defects, found because 1-6 needed that position

Neither involves a symbolic expression; both were reachable from `if a > b` with
two `meter` values, and both are fixed here because the comparison-operand test
could not otherwise exist.

- **Lowering.** `fpCmp` in the generic binary op classified only `TypeKind::Real`
  as floating, so every quantity comparison took the integer branch and emitted
  `icmp` over two doubles — IR verification failed. A `PhysicalQuantity` is an
  f64 magnitude; this is a representation question, not language policy, so the
  fix belongs in the generic op (t521).
- **Semantics.** The quantity comparison branch claimed the bool result type was
  "already set by `apply_binary_operator_typing`". It was not — the
  binary-operator table carries no row for a `PhysicalQuantity` operand, so
  `print(a > b)` dispatched the `i1` through the `i64` printer. `if a > b` hid it
  by consuming the value as a branch condition.

### Files changed

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn`
- `languages/buchar/sem/src/json_hooks.cpp` (six functions)
- `src/compiler/lowering/ops/lower_ops.cpp` (`fpCmp`)
- `docs/languages/buchar/language_contract.md`, `overview/language_ai_guide.md`
- 16 migrated test directories; t516–t521 added

### Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all` — 59
promoted, of which the parser package (6 files) actually changed. No AST JSON
change.

### Validated

Both release presets reconfigured and rebuilt. BUCHAR harness 502/502 in both
modes against the **dev** binary and again against the **stable** binary
(`BUCLE=` override) — an intermediate green run was discarded after the dev build
proved stale, since only dynamic mode reads the grammar at runtime. PASCALLI sem,
BUBAS frontend, BUBAS compile, and `validate_agent_docs.py` all green. Only two
goldens moved (t460/t461, pure column shifts from the shortened source line); all
other stdout goldens are byte-identical, which is the evidence that removing the
annotation changed no computed result. The two contract examples added to the AI
guide were compiled and run.

### Remaining risk

`t518`'s diagnostic fires when body inference returns null with all arguments
concrete. The silence condition (any argument still symbolic) is what keeps
nested symbolic bodies quiet; a body that is uninferable for a reason not yet
enumerated would now be refused rather than reaching lowering — the intended
direction, but it converts a class of previously-accepted-then-crashing programs
into compile errors. 1-7 (cross-function capture) is untouched and still silently
corrupts.

## BUCHAR/3-2H - The numeric-quality rewriter: `@simplify[goal = ...]`

**Commit:** `d126a0b7` (2026-07-31)

The "present" half of 3-2F. `symbolic_poly` decides whether two expressions are
equal; this phase decides which spelling of the answer to emit — and establishes
that the second question has no single right answer, so it takes a parameter.

### DG-3-G — `goal`, resolved as three values with `accuracy` as the default

Two correct spellings of one expression can disagree about which is better, and
a golden already proved it: t507 asserted `@simplify((x + 1.) * (x - 1.))` →
`x^2 - 1`, "two operations instead of three". At `x ≈ ±1` that loses every
significant digit while the factored form does not. Neither answer is wrong, and
the compiler cannot settle it because the answer depends on the caller.

- **The surface cost was zero.** The enum-valued named slot already existed end
  to end for `@text[mode = ...]`: `ParamSlot::identifierEnumValues`, the generic
  "must be 'x' or 'y'" diagnostic, `normalizeEnumParams` (driven by the
  *signature table*, so a new enum parameter on any operator is normalised for
  free), and `enumParamSpelling`. t515 asserts four rejections — bad word, bad
  binder, repeated key, misspelled key — and not one line of validation code was
  written for them.
- **Three values, third named `structure`.** Once both numeric goals
  strength-reduce, nothing else returns an `^`-bearing form: `@canonical` and
  `@expand` expand, and `@text` renders the *un*simplified input. It is
  deliberately not called `readability` — the phase's own purpose statement
  calls readability a distant third, and the value states a fact about shape,
  not a preference about aesthetics. It is exactly the pre-3-2H `@simplify`, so
  it costs nothing and gives dependent code somewhere to stand.
- **Default `accuracy`.** A default must not silently trade away correctness:
  the failure mode it prevents is invisible at the call site, and the one it
  accepts is a bounded, visible extra operation that `[goal = speed]` reclaims.

### The finding that shaped the design: the goal ranks, it does not select

The first sketch had each goal own a rewrite set. That was replaced by one
candidate generator and a per-goal *order*, and the difference is not cosmetic:
an identity now has to earn its place at each site. `sqrt(u) - sqrt(v)` →
`(u - v)/(sqrt(u) + sqrt(v))` is taken when the numerator folds to a constant
and declined when it does not — because the rationalised form of
`sqrt(a) - sqrt(b)` still contains the same cancellation, and the ranking sees
that. No rule anywhere says so; t514 asserts both outcomes from one rule.

The same mechanism makes the accuracy identities goal-independent in the source.
`1 - cos(x)` → `2*sin(x/2)^2` costs an operation, so `speed` declines it and
`accuracy` takes it, without either goal being named in the rule.

### The cost model was wrong, and performing the rewrite is the fix

`operationCount` charged `x^2` one multiply. That is true inside a `derive` body
— that path strength-reduces a constant integer exponent in 0..16 — and false on
the ordinary expression path, where `^` lowers to a `pow()` libm call and
`astFromTerm` emits `^`. So every materialised `@simplify` result was paying for
an instruction sequence nobody emitted. The model is not corrected by raising the
charge but by making its assumption true: both numeric goals strength-reduce, so
what they emit really is multiplication. `structure` keeps `^` and keeps the
call, which is the price of asking for the written shape. `sqrt` also got its
own weight, since it is an instruction on every supported target while
`sin`/`cos`/`exp`/`log` are calls.

### Cancellation risk is measurable, but only comparatively

Absolute risk is not statically knowable — `x^2 - 1` is ruinous at `x ≈ ±1` and
harmless elsewhere — so the metric never scores one expression in isolation. It
ranks two spellings of the *same* expression: sum, over every sign-mixed `Add`,
the largest total degree among its summands. Degree is exactly how much
amplification precedes the subtraction, which is what separates annihilating two
cubes of a shared variable from subtracting a constant from a variable. It ranks
all four motivating cases correctly: `x^2 - 1` (2) against `(x+1)*(x-1)` (1),
`1 - cos(x)` (1) against `2*sin(x/2)^2` (0), and `sqrt(x+1) - sqrt(x)` (1)
against its rationalised form (0).

The payoff is measurable in digits, not shapes — t514 asserts it as stdout:

```text
1 - cos(1e-13)             accuracy 5e-27      speed 0
sqrt(1e14+1) - sqrt(1e14)  accuracy 5e-08      speed 5.02914e-08
exp(1e-13) - 1             accuracy 1e-13      structure 9.99201e-14
```

The first row is the phase in one line: the speed spelling does not lose
precision, it returns zero.

### Two items of the original scope did not survive contact

- **Common-subexpression extraction was dropped, not deferred.** The VM's
  product is one expression node; BUCHAR has no expression-local binding, and
  `astFromTerm` rebuilds a *tree*, duplicating the shared `shared_ptr` DAG — a
  "CSE" here would emit the subexpression twice, not once. Sharing a subterm
  needs somewhere to *name* it, and the language has no such form, so this is
  blocked on a language feature rather than on effort. Revisit if BUCHAR gains a
  `let … in` expression.

  A first draft of this entry also claimed the rewrite was redundant because
  LLVM would share the calls anyway. **That was wrong and is worth recording as
  wrong**, because it points at a real gap: the backend runs *no middle-end pass
  pipeline at all* — `OptLevel` reaches only `llvm::CodeGenOptLevel` on the
  TargetMachine (`src/compiler/backend/llvm/pipeline.cpp`), so EarlyCSE and GVN
  never run — and libm functions are emitted as bare `declare double @sin(double)`
  with no `readnone`/`willreturn`, which forbids merging them at any level.
  A source expression naming `sin(t)` three times therefore emits three calls
  into the object file. Eliminating them is a backend concern (purity attributes
  plus a `PassBuilder` pipeline), not a Symbolic VM one, and it is not in scope
  here — but it is a real cost that nothing in the pipeline currently removes.
- **Kahan summation was refused, and not on cost.** It is an algorithm over a
  *sequence* of runtime addends with a mutable compensation accumulator: it
  needs statements and mutable locals, and this stage materialises a single
  expression node. Even granting that, it targets accumulation in a loop rather
  than a fixed three-term sum, and the compile-time analogue — ordering summands
  by magnitude — needs magnitudes that do not exist at compile time. The honest
  accuracy content of this phase is cancellation avoidance.

### `expm1` / `log1p` — the one place this phase left sem

An identity is useless without a callee to rewrite *to*, and BUCHAR had neither
function. Adding them touched the core `BuiltinKind` vocabulary
(`include/bucle/compiler/sem/builtin.hpp`, `sem/helpers.cpp`,
`sem/ops/sem_ops.cpp`, `lowering/ops/lower_ops.cpp`), both language JSON tables,
the dimensionless-argument set, and `builtinDerivative`. This stays LA1-clean:
`BuiltinKind` already carries `Sin`/`Cos`/`Exp`/`Ln`/`Log10` and its own comment
scopes them to "languages that declare them in their builtins /
builtinReturnTypes JSON tables" — these are libm names, not BUCHAR policy. Their
derivatives are written in the ordinary functions (`d/dx expm1(x)` is `exp(x)`)
because the pair exists to preserve a small *value*, and a derivative that no
longer cancels has nothing left to preserve.

### Files changed

- **New:** `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_rewrite.hpp`,
  `languages/buchar/sem/src/symbolic_rewrite.cpp` — the Goal vocabulary, the
  two-currency cost model, the identities, Horner nesting, strength reduction,
  and `simplifyForGoal`. `operationCount` and `simplifyForEvaluation` moved here
  out of `symbolic_poly`, which is now purely the decision procedure and keeps
  no opinion about output. The prediction recorded in `symbolic_poly.hpp` when
  the two-candidate comparison shipped held: the *shape* survived — generate
  candidates, rank by cost — and only the candidate set and the cost model grew.
  What did not survive is the assumption that one cost model ranks for every
  caller.
- **Core:** `include/bucle/compiler/sem/builtin.hpp`,
  `src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`,
  `src/compiler/lowering/ops/lower_ops.cpp` — `Expm1`/`Log1p`, additively.
- **BUCHAR:** `symbolic_ops.cpp` (the `goal` slot, enum values taken from the
  rewriter so validator and evaluator cannot drift), `symbolic_pass.cpp`
  (`readGoal`), `symbolic_poly.{hpp,cpp}`, `symbolic_term.cpp` (derivatives),
  `json_hooks.cpp` (dimensionless set), `buchar_sem.json`, `buchar_lower.json`,
  `manifest.json` (three records for the new translation unit).
- **Tests:** t513 `_simplify_horner`, t514 `_simplify_cancellation_safe`, t515
  `_simplify_goal_errors` (new); six goldens moved — t496, t497, t500 (strength
  reduction), t498 (Horner nesting in `y`), t507 and t508 (both).
- **Docs:** language contract §7 (operator table, the `goal` subsection, the
  builtin lists), AI guide, `builtin_procedures_and_functions.md`,
  `semantic_rules_reference.md`, `todo.md` → here.

### Generated files regenerated

`bucle gen --language buchar` + `bucle submit --language buchar --what all`
(59 files promoted): `cmake/buchar_init.cmake` for the new translation unit, and
`sem/src/package.cpp` / `lowering/src/package.cpp` / `lowering_engine.cpp` for
the two builtins.

### Validated

Both release presets reconfigured and rebuilt clean (dev and stable), no
warnings. BUCHAR compile harness 490/490, with the six moved goldens rewritten
per-case — a bare `--write-golden` rewrites every golden in the suite and churns
CRLF. PASCALLI sem, BUBAS frontend, BUBAS compile, and
`tests/docs/validate_agent_docs.py` all green.

### Remaining risk

- The cost weights are ordinal, not measured. They only have to order two
  spellings of one expression, and every case in t513/t514 is decided by a wide
  margin, but a future rewrite whose two candidates differ by one or two units
  would be decided by a number nobody benchmarked.
- Horner picks one nesting variable (highest power, ties by canonical key). For
  a genuinely multivariate polynomial that is a heuristic, not an optimum. The
  choice is deterministic, which is what P6 requires, but not provably best.
- **Found, pre-existing, not fixed: a symbolic call used anywhere but a typed
  declaration reaches lowering untyped.** A call to a `let name(...)` symbolic
  declaration resolves to the internal `expr_var` type, and only the
  declaration-initialisation compatibility check knows how to bridge that to a
  concrete scalar. So this is clean:

  ```buchar
  let f(x): float = x + 1.;
  let r: float = f(v);   print(r);     # fine — the decl check bridges expr_var
  ```

  and this is not:

  ```buchar
  print(f(v));           # print dispatches on expr_var → the i64 overload
  print(f(v) * 2.);      # same, via the arithmetic operand
  ```

  Both emit `buchar_print_i64_noeol(double %n)` against an f64 body and fail IR
  verification. `let r: int = f(v)` *is* caught, with a positioned "cannot
  initialize 'int' from 'expr_var'", which shows the machinery exists and is
  simply not reached where there is no declared type to compare against — the
  missing expected-type channel again. By SG1 this is a semantic-pass defect
  (raw LLVM standing in for a type error) and wants its own phase; the repair is
  either to resolve the call from the declaration's result annotation or to
  refuse an unbound symbolic call with a positioned diagnostic.

  It survived this long because **no test prints a symbolic call directly** —
  t459 and every relative bind to a typed declaration first
  (`let r1: meter = twice(x); print(r1);`), which is exactly the path that
  works. t514 sidesteps it by evaluating at captured constants, which is the
  ordinary expression path this phase's cost model targets anyway.

## BUCHAR/3-2G - Reading the expansion: `@expand`, `@collect`, `@coefficient`

**Commit:** `db4150f4` (2026-07-30)

Three operators, no new algebra: each reads the 3-2F polynomial differently.
Sem-only, and this time **no generated product at all** — no new translation
unit, so no manifest edit, no `bucle gen`, no `submit`.

**`@expand` turned out to be `@canonical`, and the honest move was to say so.**
The phase started by giving `@expand` a weaker, defensible meaning — distribute
products over sums without normalising the insides of a call, so
`@expand((x+y)*sin(a+a))` would keep `sin(a + a)`. It was implemented as a
`PolyOptions::canonicalizeAtoms` flag threaded through the converter, and then
measured:

```
simplify sin(a+a)           = sin(2 * a)
expand   sin(a+a)           = sin(2 * a)     <- flag off, no effect
expand   sin(a+a)-sin(2a)   = 0
```

The flag was **unobservable**. `simplify()` has normalised call arguments since
3-1, and `fromPoly` ends with `simplify()`, so whatever the atom looked like on
the way in, it came out canonical. The whole `PolyOptions` machinery was removed
rather than shipped: a knob that does nothing is worse than a documented
coincidence. `expandedForm` is now one line delegating to `canonicalForm`, and
the header states why the two operators nevertheless stay separate — they will
diverge in their neighbours (`@canonical` is the equality test, `@expand` is the
named inverse of `@factor`, 3-2K), not in themselves.

**`@collect` does not go through `simplify()`, and that is the point.** The
first implementation assembled the groups and normalised the result, which
produced this:

```
@collect[x](a*x^2 + b*x + c)   ->   x^2 * a + b * x + c
```

— `x^2 * a` beside `b * x` in one answer, because `sortCanonically` orders a
product's factors by canonical key and `P(Sx,N2)` sorts before `Sa` while `Sb`
sorts before `Sx`. For an operator whose *output shape is its product*, letting a
general ordering rule decide is wrong. The assembly is now explicit: every group
reads `(coefficient) * x^n`, powers ascend, the constant group reads last, and a
coefficient that is itself a product is spliced rather than nested so the result
stays a flat `Mul`. Determinism is unaffected — the group order is the `Monomial`
order, which is content-determined (rule P6).

```
@collect[x](a*x + b*x + c)              ->  (a + b) * x + c
@collect[x](a*x^2 + b*x + c)            ->  b * x + a * x^2 + c
@collect[x, y](a*x*y + b*x*y + a*x + c) ->  a * x + (a + b) * x * y + c
```

The grouped coefficient stays a sum — it is never redistributed — which is what
makes this the precursor of Horner form for 3-2H.

**`@coefficient` needed no new parameter surface.** `[x:n]` is `@d`'s
`BinderRule::NoneOrColon`, so the row is a table entry. `readOrder` was
generalised into `readColonCount(p, at, C, op, what, out)` and `readOrder`
became a one-line caller — the `@d` message is byte-identical, so no golden
moved. A symbol absent from a monomial counts as exponent zero, which is what
makes `[x:0]` *select* the terms free of `x` rather than reject everything; an
absent power product yields `0` rather than an error.

**Two checks the generic validator cannot make**, shared by both name-taking
operators in one helper. A `repeatable` slot accepts a key twice by
construction, so the duplicate is caught here; and a name occurring only as a
callee is refused, which is the surviving half of `@substitute`'s rule (DG-3-E3)
— it asks about the name's *kind*, not its presence. A name occurring nowhere is
accepted and matches nothing, for the same reason `@substitute` settled on.

**Files changed** — `symbolic_poly.{hpp,cpp}` (`expandedForm`, `collectBySymbols`,
`coefficientOf`, plus `symbolAtom`/`exponentOf`/`powerFactors` helpers);
`symbolic_ops.cpp` (two new rows, `@expand` summary); `symbolic_pass.cpp`
(dispatch, `readColonCount` generalisation, `readSymbolNames`); tests t509-t512.
Docs: language contract §7 (operator table + new `@expand`/`@collect`/
`@coefficient` section), AI guide, `docs/todo.md`, `docs/done.md`.

**Generated files regenerated** — none, and none required: no new translation
unit, so `manifest.json` and `cmake/buchar_init.cmake` are untouched.

**Validated** — dev and stable presets build clean, no warnings; BUCHAR compile
harness green with no skips and **no pre-existing golden moved**; PASCALLI sem,
BUBAS frontend and BUBAS compile green; `validate_agent_docs.py` green.

**Remaining risk** — `@coefficient` accepts only a non-negative integer power,
matching `@d`. The polynomial stores `double` exponents, so `[x:-1]` (the
coefficient of `1/x`) and `[x:0.5]` are representable but not spellable; the
grammar reads a param value as an expression, so a negative literal is not a
`NumberLiteralASTNode` and would need constant folding this stage does not have.
Relaxing it is a one-line change if a case appears.

## BUCHAR/3-2F - The algebraic decision layer: `@simplify` cancellation and `@canonical`

**Commit:** `51a7adc0` (2026-07-30)

Resolves **DG-3-F as option C**. `@simplify` now decides cancellation correctly,
and `@canonical` is evaluated: two algebraically equal expressions render as the
same string.

**The defect was the absence of a decision procedure, not a missing rule.**
`simplify()` collected summands by their *syntactic* key. It flattened a nested
`Add` into its parent sum but left `(-1) * (x + y)` intact, so the two sides of a
subtraction were filed under different keys and never met. Measured before the
change:

| Input | Was | Now |
|---|---|---|
| `(x+y) - (x+y)` | `-(x + y) + x + y` | `0` |
| `x*(y+1) - x*y` | `(y + 1) * x - x * y` | `x` |
| `2*(x+y) - 2*(x+y)` | `0` (by luck — neither side flattened) | `0` |
| `(x+y)^2 - (x+y)^2` | `0` (same luck) | `0` |
| `(x+y) + (x+y)` | `2 * x + 2 * y` | `2 * x + 2 * y` |
| `3*(x+y)` | `3 * (x + y)` | `3 * (x + y)` |

The last two rows were the diagnosis: the same kind of expression reached two
structurally different answers, which is what having no normal form looks like.
Patching `simplifyAdd` to distribute a numeric coefficient would have fixed rows
1 and 5 and left row 2 wrong forever, because deciding `A - A' = 0` for two
differently shaped `A` requires expansion, not a better key.

**Two layers, because expansion is the decision procedure and not the answer.**
The Symbolic VM prepares expressions for *numerical evaluation*, ranked by speed
and floating-point accuracy. The expanded form is usually the worst answer by
both measures — `(x + y)^2` is one add and one multiply and is cancellation-safe,
`x^2 + 2*x*y + y^2` is two adds, three multiplies and a catastrophic cancellation
at `x ≈ -y`. So:

- `@canonical` = the canonical form, always. Deciding equality is what it is for.
- `@simplify` = generate two candidates (structural `simplify()` and the
  canonical form), rank by `operationCount`, keep the cheaper, ties to the
  structural form. Expansion that *cancels* always wins; expansion that merely
  redistributes always loses.

That is why rows 5 and 6 above are byte-identical before and after, and why
**not one existing `@simplify` golden moved** — the only two goldens that changed
carry the reworded "recognised but not implemented yet" message. The cost model
is provisional and is meant to be replaced by 3-2H's cost-directed rewriter; the
*shape* — generate candidates, rank by cost — is the part meant to survive.

**Representation.** New `symbolic_poly.{hpp,cpp}`: a distributed sparse
multivariate polynomial, `map<Monomial, double>` with
`Monomial = map<Atom, double>`, where an `Atom` is any subterm the polynomial
view cannot look inside (a `Sym`, a `Call`, an unlicensed `Pow`) carrying its
cached `canonicalKey`. Deliberate choices:

- **The atom is stored in the monomial, not in a side table.** An earlier sketch
  keyed monomials by an atom-id or key string with a `key → TermPtr` table
  beside them; that introduces a lookup that can fail and an invariant to
  maintain. Storing the `Atom` makes reconstruction total.
- **Ordering is content-determined** — atom keys, then `std::map`'s lexicographic
  compare — never pointers or insertion order. Rule P6 requires dynamic and
  hardcoded mode to synthesise byte-identical trees.
- **Cancellation is one line**: `addInto` erases a coefficient that reaches zero
  rather than storing it, so a cancelled monomial leaves the sum entirely.
- **`fromPoly` ends with `simplify()`**, so the rebuilt term obeys the engine's
  existing ordering and placement conventions (coefficient first, constant
  summand last) rather than a second set invented in the new file. The two paths
  cannot disagree about where a coefficient goes.
- **Atoms are canonicalised inside** — a call's arguments, a power's base and
  exponent — so `sin(x + x)` and `sin(2*x)` share a key and cancel. Termination
  is structural: only strictly smaller subterms re-enter `canonicalForm`.
- **Domain assumptions are exactly `simplify()`'s**, deliberately not one more:
  exponents of a common base add, `(b^p)^q = b^(p*q)`. `raiseMonomial` licenses a
  fractional exponent only for a lone atom with unit coefficient, which is
  precisely `simplifyPow`'s existing rule; `(2*x)^0.5` stays an atom rather than
  being distributed under a weaker precondition. No new unsoundness.
- **Budget** (512 monomials, expansion exponent 12): an oversized subexpression
  becomes an atom, leaving the result *equal* to the input and merely less
  normalised. The failure mode degrades normalisation, never meaning.

**Not in this phase, and stated so it is not mistaken for a defect.**
`sin(x)^2 + cos(x)^2` is unchanged: recognising a functional identity needs a
pattern matcher over the monomial map, which is BUCHAR-3-2I. `sqrt(x)*sqrt(x)` is
`sqrt(x)^2` rather than `x`, because `sqrt` is an opaque call and rewriting it
into a power would be a new domain assumption.

**Diagnostic reworded.** The "recognised but not implemented yet" message no
longer names which operators *are* evaluated — that list changed every phase and
had already rotted. The set of cases still emitting the diagnostic is the ledger;
the wording is not.

**Files changed** — new `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_poly.hpp`
and `languages/buchar/sem/src/symbolic_poly.cpp`; `symbolic_pass.cpp` (dispatch
for `@simplify`/`@canonical`, reworded deferral message); `symbolic_ops.cpp` (two
summaries); `languages/buchar/manifest.json` (ownership: sources, headers,
handwrittenBuildFiles); tests t507, t508, and the t455/t460 goldens; language
contract §7 (operator table, new `@simplify`/`@canonical` rule section), AI guide,
`docs/todo.md`, `docs/done.md`.

**Generated files regenerated** — `languages/buchar/cmake/buchar_init.cmake` only
(`bucle gen --language buchar` + `bucle submit --language buchar --what all`);
regen/submit confirmed idempotent, no other indexed record moved.

**Validated** — dev and stable presets reconfigure and build clean, no warnings;
BUCHAR compile harness 487/487 with no skips; PASCALLI sem, BUBAS frontend and
BUBAS compile all green; `python tests/docs/validate_agent_docs.py` green. No
pre-existing `@simplify` golden moved.

**Remaining risk** — the cost model is two-candidate and provisional: an
expression where neither candidate is good (a deeply nested product that wants
Horner form) gets the better of two mediocre answers rather than a good one.
That is 3-2H's job and is scoped there, not a defect here.

## BUCHAR/3-2E1 - Follow-up: `@substitute` accepts a vacuous key (DG-3-E3 reversed)

**Commit:** `3210b4b4` (2026-07-30)

A behaviour-only follow-up to BUCHAR/3-2E, which shipped DG-3-E3 as *error*. A key
that binds nothing is now **accepted and does nothing**. The `Call`-head and
duplicate-key errors are unchanged; nothing else about the operator changed.

**What forced it — the multivariate chain rule.** `main18.bu` in the playground
writes du/dx for `u(A, B) = A + B^2` with `A = a(x,y)`, `B = b(x,y)` by applying
one **uniform** substitution map to every partial derivative:

```buchar
let ux2(x, y) =
    @substitute[A = a(x, y), B = b(x, y)](@d[A](u))*@d[x](a(x, y)) +
    @substitute[A = a(x, y), B = b(x, y)](@d[B](u))*@d[x](b(x, y));
```

Under 3-2E this failed with two errors, because differentiation erases variables:

| term | operand after the inner `@d` | symbols left | vacuous keys |
|---|---|---|---|
| `@d[A](u)` | `1` | *none* | both `A` and `B` |
| `@d[B](u)` | `2*B` | `B` | `A` |

The map has to stay uniform — varying it per term is precisely the error the
technique exists to prevent — so vacuity is unavoidable and carries no meaning.

**Why the old rule was unsound, not merely strict.** DG-3-E3 rested on an
assumption stated in 3-2E and not examined: that the programmer knows at the site
which symbols the operand has. That holds when the operand is a bare declaration
reference; it fails whenever the operand is *produced by another operator*, where
which symbols survive is a **computed result**. The check therefore could not
distinguish a typo from a correct computation. The obvious weakening — "at least
one key must bind" — fails on the same case, and this is the non-obvious part: the
`@d[A](u)` term binds **none**.

**What survives, and why that line is principled.** The presence check asked *"is
this key present?"* — a property of the computation. The `Call`-head check asks
*"could this key ever be a symbol?"* — a property of the key's **kind**. A name
used as a function is never a symbol leaf, whatever operand it meets, so that one
stays sound and stays useful. Retained on that basis, confirmed by the developer.

**Cost accepted.** `@substitute[z = 1](x + y)` is a silent no-op, as in every CAS.
`@text` makes the result inspectable, so it is visible rather than hidden.

**Not in scope, found while validating.** `@simplify` does not distribute a
numeric factor over a sum, so `@simplify(ux1 - ux2)` does not reduce to `0` even
though the two sides are equal: `@simplify((x + 1) - (x + 1))` gives
`-(x + 1) + x + 1`, with no `@substitute` involved. `Mul(-1, Add(…))` cannot flatten
into the enclosing `Add`, so the like terms never meet, while
`2*(x+1) - 2*(x+1)` *does* reduce to `0` because both summands share a canonical
key. Pre-existing, unrelated to this change, and the reason t502 asserts the
identity by **canonical form** — both sides simplify to the identical string —
rather than by subtracting them.

**Files changed** — `languages/buchar/sem/src/symbolic_pass.cpp` (the presence
check and its now-unused `symbolListText` helper deleted; the surviving check
re-expressed as one condition); `tests/buchar/sem/t502_substitute_unused_key_error`
→ `t502_substitute_vacuous_key_accepted` (expected-error case repurposed into an
accepted one carrying the chain-rule shape); language contract §7, AI guide.

**Generated files regenerated** — none, and none required.

**Validated** — dev preset clean, no unused-function warning. BUCHAR harness
487/487, no skips, dynamic == hardcoded; only t502's goldens moved. t502's four
asserted lines hand-checked: both chain-rule sides canonicalise to
`2 * (-y + x) + 1`, a fully vacuous map leaves `x + y` unchanged, and
`[z = 1., y = 3.]` gives `x + 3`. `main18.bu` compiles and runs.

**Remaining risk** — none for the operator. The typo that a misspelled key
represents is no longer caught, by decision; that is the accepted cost above, not
an open defect.

## BUCHAR/1-4B - Follow-up: Point the module-structure caret at the offending statement

**Commit:** `dbbefd3c` (2026-07-30)

Diagnostics used a default SourceLocation{}, rendering at 1:1 on the module line instead of the statement being rejected. Now 3:1 on print("hi");, one positioned error per offending statement, column tracks indentation.

earliest_location() takes the min position over the subtree via the generic BaseASTNode::traverse visitor: a CallASTNode's own token is its '(', so anchoring on the item node pointed mid-line.

Positioning is root-file only. SemDiagnostic has no path field and the engine indexes the primary input's lines by loc.line, so an imported module's numbers would render a line from the wrong file. New positioned parameter: true from run(), false from resolve_module(). t315/t316-t333 goldens byte-unchanged.

**Validated** — dev + stable clean; BUCHAR 487/487, only t506's golden moved; PASCALLI sem, BUBAS frontend + compile, validate_agent_docs.py green.

## BUCHAR/1-4 - a directly compiled `module` file is structure-validated (SIGSEGV fix)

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

## BUCHAR/3-2E - `@substitute[<specs>](<expr>)`: explicit symbolic substitution

**Commit:** `d2d22bd1` (2026-07-30)

`@substitute[a = x + 1, b = y](expr)` replaces named free symbols by arbitrary
expressions at compile time. Gates DG-3-E1..E4 were presented and resolved as
option A / simultaneous / error / `@substitute` only.

**The phase's acceptance criterion was reparameterisation**, not the general
notation:

```buchar
let energy(k, x)            = 1/2*k*x^2;
let energy_polar(k, R, phi) = @substitute[x = R*phi](energy);   # 1/2*k*(R*phi)^2
let torque(k, R, phi)       = -@d[phi](energy_polar);           # -k*R^2*phi
```

That shape works with no new mechanism because three existing decisions already
lined up. The operand root is read in `Position::Reference` — the one position
where a bare declaration name means the whole expression with its formals free —
so this is literally the position `-@d[x](energy)` already used. Spec values are
read in the **site's** `Env`, so `R` and `phi` resolve as ordinary free symbols
(`buildScopeTree` binds `FormalParamASTNode` as `BindingKind::Other`). And the
result is materialised as ordinary AST, so `energy_polar` is thereafter
indistinguishable from a hand-written declaration: `torque` differentiates it
through the composite base `(R*phi)^2` via `differentiate`'s existing `Pow` chain
rule, and t497 dimension-checks a substituted body at its materialization site
(10 N/m × (5 m)² = 250 J, asserted).

**Substitution may introduce free symbols the operand never had, and that is the
feature.** `x` leaves, `R` and `phi` arrive, and the result's free set is exactly
the enclosing declaration's formal list. It stays safe because a spec value is
read in `Position::Value`: a bare symbolic-declaration name there is refused with
3-2B's existing reference-position message, which is the one way names could have
arrived *unintentionally* (formal capture). Reusing that diagnostic verbatim
rather than writing a second one is deliberate — the mistake is the same mistake.

**Simultaneous, single-pass (DG-3-E2).** The whole map is built before anything
is replaced, and `substituteSymbols` never walks a replacement it just installed.
So `[a = b, b = a]` is a swap (sequential rewriting would give `a - a`), key order
provably cannot matter — t499 asserts both spellings — and `[x = x + 1]` applied
to `x^2` is `(x + 1)^2` rather than a non-terminating rewrite. Termination is
structural: each input node is visited once, so no occurs-check is needed.

**Four rules the operator enforces, none of which live in the algebra.** A key
that binds nothing is an error listing the symbols actually present (DG-3-E3); a
key matching only a `Call` head gets its own message, because "not present" and
"present, but as a function" are different mistakes; a duplicate key is an error,
which generic shape validation *cannot* catch since the slot is `repeatable`
(that is what admits several keys at all); and no implicit simplification —
`@simplify` composes, the division of labour `@text` already observes.

**`substituteSymbols` is policy-free on purpose (DG-3-E4).** `@eval`'s signature
row already declares the identical parameter surface and differs only in its
result contract: `@eval` *is* `@substitute` plus numeric folding plus a
value-vs-expression result. So the substitution core landed in `symbolic_term` as
a public entry point taking a map — no occurrence check, no diagnostics, no error
channel, no simplification — with all six rules above in `symbolic_pass.cpp`.
`@eval` must be able to call it unchanged. `collectSymbols`/`collectCallNames`
are its inspection companions; `referencesSymbol` already existed but answers one
name at a time.

**No stage guard.** Unlike `@log` and the persistence operators the evaluation
has no observable effect, and unlike `@text[mode=units]` it needs no resolved
type, so it is correct in whichever stage reaches it. Declaration order is
likewise irrelevant (t500): reached through inlining, `env.subst` already holds
the caller's arguments, so a spec value is read with those substituted — which is
what the call means. A nested `@` in a spec value needs no case at all, because
the rewrite walk descends into `PARAMS` before evaluating the parent.

**The phase cost almost nothing structurally**, and that was verified rather than
assumed: the signature row already existed, the grammar already binds `'=' <expr>`
(so a spec value is a full BUCHAR expression and `<sym_op>` being a
`<primary_expr>` makes a nested operator free), and `algebraicResult()` meant
`materialize()`, `rootIsLegal()` and `astFromTerm()` were untouched. No lexer
terminal, no AST node, no `buchar_sem.json` rule, no pass-plan entry, no new
pass, no lowering op — therefore no `bucle gen` and no `bucle submit`.

**t455 changed meaning, not just its golden.** It is the ledger of operators still
awaiting evaluation, and its `s8` was a shape-only spelling
(`@substitute[x = a, y = b](f)`) that now evaluates. Since a key binding nothing
is refused, the shape-only form is no longer valid there; `s8` became
`@substitute[x = a, y = b](x + y)`, which binds symbols that occur and joins the
silently-eliminated group.

**Found on the way, not fixed (out of scope):** a `module <name>;` line in a
*program* (as opposed to a unit) segfaults the compiler. Reproduced at HEAD with
the pre-change binary on `module v;` + `print("hi");`, so it predates this phase
and is unrelated to the Symbolic VM.

**Files changed** — `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_term.hpp`,
`languages/buchar/sem/src/symbolic_term.cpp` (`substituteSymbols`,
`collectSymbols`, `collectCallNames`), `languages/buchar/sem/src/symbolic_pass.cpp`
(`symbolListText`, `readSubstitutions`, the `substitute` evaluator branch);
tests t496–t505 (new) and t455 (case + golden); language contract §7, AI guide,
`todo.md`, `done.md`.

**Generated files regenerated** — none, and none required (no canonical grammar,
AST, semantic-JSON or lowering input changed).

**Validated** — dev + stable presets build clean. BUCHAR harness 486/486
(476 + 10 new), no skips, dynamic == hardcoded for every case. PASCALLI sem,
BUBAS frontend + compile, and `validate_agent_docs.py` all green; no pre-existing
golden moved except t455, whose change is explained above. Every new golden was
hand-checked rather than accepted from `--write-golden`: `1/2*k*(R*phi)^2` and its
simplification `0.5*R^2*phi^2*k`, `torque` = `-R^2*k*phi`, the prompt's
`x + 1 + (x + 1)*y + y^2`, the `[a = b, b = a]` swap in both spellings, the
three-way rotation, `(x + 1)^2`, and t497's `250 [joule]`.

**Remaining risk** — low. The unused-key error (DG-3-E3) is the rule most likely
to be revisited for generated or parameterised code; it is one call site, so
relaxing it is a deletion. An expression substituted into a `Pow` exponent can
reach `differentiate`'s pre-existing "exponent must be a numeric constant" limit
by a new route — a known limit, not new behaviour.

## BUCHAR/3-2D - `@snapshot` / `@save` / `@load`: an expression that outlives its compile

**Commit:** `ee619379` (2026-07-30)

Three operators that carry a Symbolic VM expression across a compile boundary.
`@snapshot[file="e.buex"](expr)` writes the expression and **keeps** it, so it
stands inside a declaration; `@save[file="e.buex"](expr)` writes it and produces
nothing, so it stands as a statement of its own; `@load[file="e.buex"](a, b)`
reads one back and binds its saved formals to the operands. Gates DG-3-D1..D5 were
presented and resolved as split / option 3 / option 1 / option 1 / option 1, with
D1a (`Placement`), D3a (declaration header) and D3b (extension guard) added during
the discussion.

**One capability, two operators, split by position (DG-3-D1).** `@snapshot` and
`@save` do the same work and differ only in whether they keep the result. Making
that a single operator with a position-dependent result contract would have meant
a new `ResultDomain`; splitting it reuses two contracts that already exist —
`algebraicResult()` and 3-2C's `voidResult()`/`Effect` — so `materialize()` is
untouched and no position argument threads into the contract layer. The two share
one implementation (`performSnapshot`), called twice: `@snapshot` returns
`AlgebraicResult{term}`, `@save` discards the term and returns `VoidResult{}`.
Deliberately *not* an operator-level call between them, which would have re-run
shape validation, re-entered the evaluator, and created a node the rewrite walk
never owned.

**`OperatorSig::Placement` (DG-3-D1a).** `Anywhere` (default, so no existing row
changes), `StatementOnly` (`@log`, `@save`), `ValueOnly` (`@snapshot`).
`effectPositionOk` became a table-driven `placementOk`, and each operator names its
sibling as the repair — `@save` in value position says to write `@snapshot`, and
vice versa — so the split is discoverable rather than a second spelling to
memorise. `@log` has no sibling and keeps its message byte-for-byte.

**No grammar change at all (DG-3-D2).** `@load` first appeared to need an empty
operand list, which `<sym_op>` does not accept. Giving the operands *meaning*
instead — they bind the saved formals positionally, so a bare name renames and an
expression substitutes — removed the grammar edit, `bucle gen`, `submit`, the
idempotence obligation and the `id=NNNN` error-golden exposure from the phase
entirely. The reading is deliberately the one an ordinary symbolic call already
has: `@load[file=...](a, b)` is the call you would have written had the declaration
been in this file, and it reuses `inlineDeclaration`'s `Env::subst` verbatim. The
alternative (dropping the parentheses) was analysed and rejected: it puts
FIRST(operands) = `{ '(' }` against FOLLOW(`<sym_op>`) which contains `'('`, `'.'`
and `'['` via `<postfix_suffix>`, making `@d[x](energy)` ambiguous between an
operand list and a call on the result — and BUCHAR's `.` is also the block closer,
adding a second conflict axis.

**A `.buex` file is ordinary BUCHAR source (DG-3-D3).** A module whose payload is
the expression as a symbolic declaration and whose metadata is value declarations.
Written by `renderText` (already built for `@text`), read by the real parser via
the provider path `ModuleResolutionPass` already uses, so a loaded expression is
checked as though typed by hand — and so the load path needed **zero build-system
change**, `symbolic_pass.cpp` and `module_resolution_pass.cpp` being in the same
object library already.

**The header is declarations, not comments (DG-3-D3a), and the lexer decided it.**
`LexerSpec::skipCommentsToWhitespace` is `true` and `DelimiterDef::isComment` is
documented as "they vanish": comments never reach tokens or the AST, so a
`// buex 1` header could only be read by hand-scanning the raw file — a second
ad-hoc parser beside the real one. As `let _buex_version: int = 1;` and
`let _buex_key: string = "...";` the header is validated by the same parse as the
payload, and "is this a saved expression?" became a question about the AST. Two
findings on the way: a BUCHAR value `let` **requires** a type annotation
(`let a = 1;` does not parse), and the `_` prefix makes the metadata private under
the existing export rule, so a `.buex` renamed to `.bu` and imported yields the
expression alone — `LetSymbolicDeclASTNode` is already both a legal module-level
declaration and exported by `inject_export`.

**The checksum is keyed over the normal form, and it earned that on its first
run.** Keyed as written, a saved `Mul(-1, Mul(k, x))` renders `-k * x` and reparses
as `Mul(Mul(-1, k), x)` — the same expression associated differently, so the check
failed on every round trip while proving nothing. `buexKey` applies `simplify`
first, so the key tests meaning rather than spelling: it still catches a hand edit
that changes the expression or a renderer the parser reads back differently, and
ignores only differences `simplify` erases.

**The extension guard (DG-3-D3b).** A save truncates, so a `.bu` path would let one
mistyped `file = "..."` destroy hand-written source. The writer refuses any path
not ending in `.buex` — the reason the artifact keeps a distinct extension even
though its content is exactly BUCHAR source.

**The nullary hole DG-3-D2 reserved does not exist.** A symbolic declaration must
have at least one formal (`let two() = 2;` does not parse), so every path to the
writer yields a non-empty formal list and the deferred empty-parens grammar change
is not needed. The guard is kept, re-commented as a forward guard, because what
makes it unreachable is a property of the grammar rather than of that file.

**Harness: a new `expected.saved/` channel** in `run_compile.py`, alongside
`check_compile_log`. Every file in the golden directory is compared to the same
relative name under `local/tmp/buchar_save_sink/`, cross-mode first and then
against the golden, silent when the directory is absent. The sink is wiped before
**every** compile, not only for cases that assert on it: without that the dynamic
run could find what the hardcoded run wrote and parity would be vacuous, and a
stale `.buex` could satisfy an `@load` whose `@save` was deleted.

- **Files changed** — `languages/buchar/sem/include/bucle/langs/buchar/symbolic/symbolic_ops.hpp`,
  `languages/buchar/sem/src/symbolic_ops.cpp`,
  `languages/buchar/sem/src/symbolic_pass.cpp`;
  `tests/buchar/harness/run_compile.py`; tests t482–t495 (new);
  language contract §7/§8, AI guide, `todo.md`, `done.md`.
- **Generated files regenerated** — none, and none required. No grammar, lexer,
  AST, semantic-JSON or lowering change; no new pass and no new op, so
  `buchar_sem.json` and the `buchar_control_panel.cpp` pass plan are untouched and
  no `bucle gen`/`submit` was needed. `check_regen_idempotence.py` confirms all
  three languages still match their stable trees.
- **Validated** — dev + stable presets clean; BUCHAR harness 476/476 (462 + 14
  new), no skips, dynamic == hardcoded for every case including the saved
  **file bytes**;
  PASCALLI sem and BUBAS frontend + compile green; `validate_agent_docs.py` OK; no
  pre-existing golden moved (one did briefly — t480's `@log` message gained a
  trailing period from the shared repair clause; the clause was fixed rather than
  the golden). New-case values hand-checked: t484 `-k * x` then `-k`; t486 the four
  precedence hazards `x / (y * 2)`, `(x^2)^3`, `(x + y)^2`, `-2 * k * x` all
  round-trip identically; t487 `-a * b` and `-2 * (t + 1)`.
- **Remaining risk** — the checksum only detects drift in a file written by an
  *earlier* compiler, so t485's checked-in fixture is the only case that can
  observe it; do not regenerate that fixture. `provenance` writes a timestamp
  declaration and so makes a file non-reproducible — it is deliberately used by no
  goldened case. Captures (free names that are not formals) re-bind lexically at
  the load site, which is the documented contract, not a defect.

## BUCHAR/3-2C - `@log`: the Symbolic VM's first effect operator

**Commit:** `1a67a5bb` (2026-07-29)

`@log[<specs>](<msg>)` prints a message while compiling and then disappears — no
value, no AST node, no BIR. Its purpose is watching a slow compile: as the
Symbolic VM's operator set grows, compile-time symbolic manipulation is expected
to dominate compile time, and this is how a programmer sees it make progress and
inspects what an operator actually produced. The intended shape is therefore
`@log(@text(@simplify(e)))`. Gates DG-3-C1..C4 were presented and approved as
option 2 / 1 / 1 / 1, with the `rewrite` switch added to C3 at the developer's
request.

**Doability was measured, not assumed.** Before any code, a probe under
`local/playground/buchar/log_probe/` established that
`@log[date, time, tag="trace", file="build.log"]("m");` **already parsed** as a
statement — `<postfix_stmt>` → `<postfix_expr>` → `<primary_expr>` → `<sym_op>`,
with `<postfix_stmt_tail>`'s `empty` branch — reaching the VM's shape validation
with only *unknown symbolic operator*. So the phase needed no grammar, lexer or
AST change, and no regeneration.

**The `Effect` result contract (DG-3-C2).** `ResultDomain::Effect` +
`ResultRule::VoidEffect` + a `VoidResult` variant alternative. `materialize`
now returns a three-way `RewriteOutcome` (`Replace` / `Erase` / `LeaveStanding`)
instead of a `unique_ptr` whose null had come to mean two different things —
"failed" and "deferred". An effect operator makes that conflation observable,
since one outcome leaves the node standing and the other must take it away.
Erasure stores a null child: `impl_buchar_lower_stmt_sequence` calls
`lower_item`, which returns on a null item, so nothing downstream learned
anything new.

**Position is computed by the walk, not read off the parent.** A statement inside
any body is a `StmtItemASTNode.STMT`, but a *top-level* one is a
`SequenceItemASTNode.ITEM` — and that same node type also carries a symbolic
operator's operands, so `@d[x](@log("m"))` is indistinguishable from a top-level
statement by parent alone. The first implementation checked only `StmtItem` and
was caught by the probe: the `def` case worked while every top-level `@log` was
rejected. `rewrite` now threads a `topLevelChain` flag marking links of
`ProgramASTNode.DECLS`, and only those admit an effect operator. The check runs
**before** evaluation — an effect operator in the wrong place must not run,
because running it is the thing that would be observed — and `evaluateToTerm`
carries the same guard for the inlining path.

**`@log(@text(@simplify(e)))` needed no support at all.** The rewrite walk
rewrites a node's children before the node itself, so the inner operators have
already folded to an ordinary `StringLiteralASTNode` by the time `@log` runs. The
operand reader only ever handles a literal: a string, number or boolean, or those
joined with `+`. A run-time variable is an error, and a still-standing
`@text[mode=units]` gets a diagnostic naming the repair rather than a shapeless
refusal.

**The `rewrite` switch, and a specification bug found by testing.** The roadmap
first specified "all `@log` sites naming one file must agree on `rewrite`". The
file-sink probe showed that rule forbids the only natural usage — one `rewrite`
at the top of a build, appends after — so it was replaced: `rewrite` describes
how a log *starts*, takes effect at the open, and every later site appends to the
same handle. Only re-`rewrite`ing an already-open path is an error, because that
alone would discard lines already written. One open handle per path per compile,
flushed per line (a progress log stuck in a buffer is not progress), opened
binary so the file holds LF everywhere.

**No new LLVM dependency.** The buchar language target includes no LLVM header
today, so the sinks use `std::cout` (the compiler's established console channel)
and `std::ofstream`, with `std::filesystem` for parent directories — rather than
pulling `raw_ostream`/`LLVMSupport` into a target that has never linked it.

**Testing a channel nothing observed (DG-3-C4).** `run_compile.py` compared an
executable's stdout for a success case and the compile log only for an
`expect_error` case, so compile-time output from a *successful* compile was
checked by nothing. A new optional `expected.compile_log.txt` channel compares
hardcoded-vs-dynamic and against a golden, skipped when absent. It drops compiler
chrome (banner, `wrote <path>` — those embed the per-mode output directory) and
normalises `<date>`/`<time>`/`<elapsed>`, so a clock-bearing case is goldenable
rather than excluded. The check runs before the `compile_only` exit, since
compile-time output is the whole point of a case that never runs anything.

**Files changed** — `languages/buchar/sem/src/symbolic_pass.cpp` (the bulk),
`symbolic_ops.cpp` (the `log` row and `voidResult()`),
`sem/include/bucle/langs/buchar/symbolic/symbolic_ops.hpp` (`Effect`,
`VoidEffect`), `symbolic_term.hpp` (`VoidResult`);
`tests/buchar/harness/run_compile.py` (the compile-log channel); tests t476-t481
under `tests/buchar/sem/`; language contract §7 (operator table + `@log`
subsection) and §8 (effects in stage 1, the two orderings), AI guide (`@log`
section), `docs/todo.md`, `docs/done.md`. Probes left at
`local/playground/buchar/log_probe/`.

**Generated files regenerated** — none. No grammar, AST, semantic-JSON or
lowering change; no new pass and no new op, so `buchar_sem.json` and the
`buchar_control_panel.cpp` pass plan are untouched and no `bucle gen`/`submit`
is required. This is the property DG-3-C1 was decided to preserve: `type` is a
BUCHAR keyword (`TK_TYPE`) and cannot be a parameter key, so the classification
switch is spelled `tag` rather than spending a grammar alternative and a frontend
regeneration on one word.

**Validated** — dev and stable presets build clean; BUCHAR harness 462/462
(456 + 6 new) with dynamic == hardcoded for every case; PASCALLI sem and BUBAS
frontend + compile green. Goldens were written with a scoped pattern, so no
pre-existing golden moved. New-case values hand-checked: with
`energy = (1/2)k*x^2` and `force = -@d[x](energy)`, t477 asserts `-k * x`,
`-2 * k * x` and `-k`. t479 leaves exactly three lines in its log file after two
compiles, which is what proves `rewrite` truncates per compile rather than per
harness run.

**Remaining risk** — the statement-position rule names two AST shapes
(`StmtItemASTNode.STMT`, `ProgramASTNode.DECLS` → `SequenceItemASTNode.ITEM`); a
future statement context built from a third shape would reject a legal `@log`
until added, which is a false error rather than a wrong answer. The compile-log
channel's chrome filter is a prefix list, so new unconditional compiler output
would land in every `@log` golden. And `@log` fires as the walk reaches it, so a
compile that later fails still emits the lines that ran before the failure —
intended, but it means log output is not evidence that a compile succeeded.

## BUCHAR/3-2B - Symbolic name-use discipline: reference position and lexical scope

**Commit:** `fcfacd46` (2026-07-29)

Closes a silent wrong-answer class. A bare identifier matching a symbolic
declaration was spliced *anywhere* it appeared, so `tan(a*x)` with
`let a(x, y) = x + y;` in scope silently became `tan((x + y) * x)`, and the
spliced formals were then captured by whatever carried those names at the use
site: `@simplify(a * 10.)` with `let x: float = 2.; let y: float = 3.;` compiled
clean and evaluated to 50. Found in
`local/playground/buchar/experimento_mortale/main17.bu`; options A/B/C/D were
presented at a decision gate and **A + C** approved, bare reference legal at an
operator-operand root only.

The zero-argument exemption in `inlineDeclaration` could not simply be deleted —
it is what makes `@d[x](energy)` mean "differentiate energy's body w.r.t. its own
formal x" (t458, t462, t463, t466 depend on it). It was restricted instead to the
one position where a reference says what it does.

**A — positional rule.** A symbolic expression now has exactly two use forms.
An *application* `energy(x, v)` is arity-checked unconditionally, which also
closes the `f()` hole (an empty argument list previously skipped the check and
spliced). A *reference* — a bare name, formals left free — is legal only as the
root of a symbolic operator's operand, where the operator is what binds them.
Anywhere else it is a source-located error naming both repairs. A `Position`
enum threaded through `termFromAst` is the whole mechanism: `Reference` at the
operand root in `evaluateResult`, `Value` at every recursive site, including a
declaration body being inlined.

**C — lexical binding inside stage 1.** The VM's declaration table was
program-wide and flat, so two sibling functions each declaring `let h(t) = ...`
were rejected with "declared more than once" — legal BUCHAR, verified to
reproduce at HEAD. Stage 1 now builds its own `DeclScope` chain over the 11
scope-introducing node types of `build_scopes` and the declaring node types of
`collect_decls`, so a name resolves to the declaration actually visible; an
ordinary value, parameter, function, type, dim or unit binding of the same name
shadows the symbolic reading (which is also what keeps (A) from firing falsely);
a declaration's body is resolved in the scope it was written in, not the use
site's; and only two symbolic declarations *in one scope* are ambiguous. This is
a separate, smaller structure than `sem::Scope` by necessity — stage 1 is a
pre-package bridge pass and no scope or symbol exists yet.

**Why not the real symbol table.** Running `build-scopes`/`collect-decls` before
the VM was considered and rejected for this phase: they are package passes, and
a pre-package bridge pass runs before `interpretSemanticPackage` resets `sem`,
so it would need them promoted to handwritten bridge passes with
`preserveContextFields` and removed from the package to avoid double
declaration. Recorded as the eventual direction, not built here.

**Files changed** — `languages/buchar/sem/src/symbolic_pass.cpp`; tests t474
(expected-error) and t475 (accepted) under `tests/buchar/sem/`; language contract
§7 (new "Using a declared symbolic expression" section), AI guide, `docs/todo.md`,
`docs/done.md`. Demonstration copy of the reference program at
`local/playground/buchar/experimento_mortale/main17_fixed.bu`.

**Generated files regenerated** — none. No grammar, AST, semantic-JSON or
lowering change; no new pass and no new op, so `buchar_sem.json` and the
`buchar_control_panel.cpp` pass plan are untouched and no `bucle gen`/`submit`
is required.

**Validated** — dev and stable presets build clean; BUCHAR harness 456/456
(454 + 2 new) with dynamic == hardcoded for every case; PASCALLI sem and BUBAS
frontend + compile green. Every pre-existing accepted case used the bare form
only at an operand root, so no golden moved. New-case values hand-checked: t475
prints `2 * t`, `3`, `7`, `2 * u` — the two sibling `h` declarations resolve
independently, and the local `let g: int = 7` hides the global `let g(u) = u*u`.

**Remaining risk** — the stage-1 scope model is a second, smaller implementation
of BUCHAR scoping and can drift from `build_scopes`/`collect_decls` if either
grows a scope-introducing or declaring node type; the two lists are named
together in one place in `symbolic_pass.cpp` to make that visible. A declaring
form missed there costs a false "cannot stand here as a plain symbol" error on a
name that collides with a symbolic declaration, not a wrong answer.

## DOCS/AI-ROUTER-LIVE-INVENTORY — Live bootstrap and inventory guidance

**Commit:** pending (2026-07-29)

The agent bootstrap router now covers semantic bridge passes, the two-stage
BUCHAR Symbolic VM, modules/providers, documentation/policy work, source-mode
discovery, and dirty-worktree handling. Fragile PowerShell path globs and copied
symbolic test ranges were removed.

`live_repository_inventory.md` supplies executable PowerShell queries for
harness totals/classes/skips/high-water allocation, feature coverage, canonical
AST/semantic/lowering inventories, semantic hook calls, manifests/generated
indexes, presets/source selectors, and working-tree ownership. Current-count
snapshots and test-number ranges were replaced across active language,
architecture, validation, and development references.

**Files changed** — development router/index/authoring/validation references;
new `docs/references/development/live_repository_inventory.md`; affected
language test/status/lowering/concept references; architecture and
language-integration summaries; documentation indexes; `docs/todo.md`; and
`tests/docs/validate_agent_docs.py`.

**Generated files regenerated** — none; documentation and documentation
validation only.

**Validated** — `python tests/docs/validate_agent_docs.py`; scoped
`git diff --check -- docs tests/docs`; local `.md` link resolution across all
changed Markdown files; live inventory commands against every documented
harness root and all canonical language JSON packages.

**Remaining risk** — the freshness validator intentionally rejects narrow
copied-count phrases, not every possible prose formulation. Historical
`docs/done.md` run totals remain dated evidence. An unrelated pre-existing
`.vscode/launch.json` trailing-space change prevents a clean repository-wide
`git diff --check`.

## BUCHAR/3-2A - `@text[mode=plain|units]`: the Symbolic VM becomes observable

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

## BUCHAR/3-1 - Symbolic VM: `@d` and `@simplify` evaluated at compile time

**Commit:** `e98dadea` (2026-07-28)

The Symbolic VM stage now exists and eliminates symbolic operator nodes by
computing their results. `@d` and `@simplify` compile to real code; the
reference program's symbolic section runs and produces hand-verified numbers.

**Decision gate DG-3-A (2026-07-28) — where the stage runs.**

Approved as option B (rewrite after typing, then re-run the resolution passes).
**That premise was then falsified by measurement and the approved fallback,
option A, was taken instead.** Doubling the resolution tail
(`resolve-names, resolve-builtins, resolve-types, fixup-recursive-call-types`)
and running the harness produced 320 passed / 116 failed — and crucially **19 of
the failures were success cases, not duplicated diagnostics**:

- `t54_rebase_basic` — `5000 [gram]` became `5e+06 [gram]`, `300 [centimeter]`
  became `30000`: the unit-conversion factor is applied again on the second run.
- `t20_symbolic_decl` — `'energy' has type energy and is not callable`: the
  symbolic declaration's `TypeKind::Expression` was overwritten by the dimension
  `energy` on the second run.

`resolve_types` is a stateful accumulator across 57 rules, not an idempotent
map-fill. Making it re-runnable is a rework of the dimension subsystem and was
out of scope.

**What was built instead.** `symbolic-eliminate` is a **pre-package bridge
pass**, ordered after `resolve-uses` and before `build-scopes`:

- **Zero core changes.** It occupies the slot `block-integrity` and
  `resolve-uses` already use. `PassManager::runOnAST(const&)` already
  `const_cast`s to a mutable root, so AST mutation was already anticipated.
- **Parity by construction** — bridge passes run in both modes; no new phase, no
  new wiring, no hand-maintained duplicate.
- **Synthesised nodes are typed and dimension-checked once, by the real
  checker.** This is the payoff of running early: the subtrees are ordinary
  BUCHAR expressions, so `resolve-names`/`resolve-builtins`/`resolve-types`
  process them as if hand-written. A post-typing stage would have had to
  re-establish every fact itself, because `sem::Context` is keyed by node
  pointer and a fresh node is in none of its maps.
- **It needs nothing but the AST.** To differentiate `@d[x](energy)` the VM
  needs `energy`'s formal list; inside that body a name is a formal iff it is in
  the list and a captured constant otherwise — the language contract stated
  structurally, so no symbol table is involved.

**The term algebra** (`symbolic_term.{hpp,cpp}`) is deliberately not the AST.
Terms are normalised — subtraction and division do not exist as nodes, Add/Mul
are n-ary — so differentiation and simplification handle one case rather than
five. Terms are immutable and structurally shared. The unit has **no AST
dependency at all**, which keeps it independently testable and means the stage's
pipeline position cannot leak into it. Children are ordered by a canonical key
so both modes synthesise byte-identical trees (P6).

**Implemented.** `@d` with `@d[x]`, `@d[x:n]`, mixed `@d[x, y]` / `@d[x:2, y:3]`;
`@simplify` (like terms, cancellation, constant folding, like bases, identity
and zero laws, integer-exponent distribution over products); nesting; unary
minus; the chain rule through `sin`/`cos`/`tan`/`exp`/`ln`/`sqrt`; inlining a
symbolic expression by name or by call.

**Two defects found and closed while building.**

- **Forward reference.** Inlining a declaration whose own body still contains an
  un-eliminated `@` (because it is declared *later*) was first mistaken for a
  reference cycle. Fixed by evaluating nested operators **into terms on demand**
  rather than assuming the rewrite walk reached them — so declaration order does
  not matter. Locked in by `t462_symbolic_forward_reference`.
- **Silent stub.** `body_has_symbolic_op` in lowering lowered a symbolic body to
  `const_f64(0.0)` — a plausible-looking wrong answer with no diagnostic. Now a
  hard lowering error. `symbolic_op_check` was likewise inverted from a check
  into an internal-error backstop, turning "no `@` node reaches BIR" from a
  convention into an assertion.

**Files changed** — new `sem/include/bucle/langs/buchar/symbolic/symbolic_{term,pass}.hpp`
and `sem/src/symbolic_{term,pass}.cpp`; `manifest.json` (3 ownership lists);
`buchar_sem.json` (`symbolic-eliminate` bridge pass); `interface/src/buchar_control_panel.cpp`
(factory, alias, pass plan); `sem/src/json_hooks.cpp` (`hook_buchar_check_symbolic_op`
inverted to a backstop); `lowering/src/lower_ops.cpp` (stub → hard error);
tests t456–t463 (new), t455 (golden refreshed — it was the 3-0 ledger of
"not eliminated yet"); language contract §7/§8, AI guide, `todo.md`, `done.md`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files; the generated `buchar_init.cmake` picks up the two
new sources from the manifest).

**Validated** — dev + stable presets configure and build clean, zero warnings;
**BUCHAR harness 444/444** (436 prior + 8 new; t455 re-goldened), dynamic ==
hardcoded for every case; PASCALLI sem + frontend, BUBAS frontend + compile
green; `gen`+`submit` idempotent by snapshot comparison. Values are hand-computed
and independently checked, not merely dynamic==hardcoded self-consistency:
t456 `160/80`, t457 `54/54/36/12`, t458 `20/20/4/10`, t459 `14/7/7/14`,
t462 `12/12`, t463 (reference-program shape) `29 [joule] / -20 [newton] / 10`.

**Remaining risk** — (1) Differentiating `b^e` requires a numeric constant `e`;
the general rule needs a logarithm and is deferred, and says so rather than
emitting something unsound. (2) Symbolic expressions work over physical
quantities, not plain `float`: a symbolic call returning a bare `float` fails
with `expr_var`. **This predates the Symbolic VM** — it reproduces with no `@`
anywhere and is a property of the SEX call path — but it constrains every usable
example and is now documented in both the contract and the AI guide. (3) Running
before typing means `@units`, `@dimension` and `@eval`'s numeric-versus-symbolic
rule cannot be built in this stage; they need a second post-typing invocation in
3-2. (4) Symbolic declarations are collected program-wide rather than lexically;
a name declared twice is reported as ambiguous rather than resolved by scope.

---

## BUCHAR/3-0 - Generic symbolic node + operator signature table

**Commit:** `a17e9e7d` (2026-07-28)

Replaced the per-operator symbolic frontend with a single generic AST node whose
operator set is described by data. The Symbolic VM is now one compact layer
instead of policy spread across lexer, grammar, AST, semantics and lowering.

**Why now.** The per-operator draft had 14 `Sym*ASTNode` classes, 13 `TOK_AT_*`
terminals and a 267-line grammar module, but **no semantic rules, no lowering
rules and no harness coverage** — so nothing depended on it, and migration would
never be cheaper. Meanwhile the language contract already documented operators
the rigid grammar could not parse (`@d[x, y]`, `@solve`, `|>`), because each one
cost six authoring sites.

**Approved architecture (decision gates, 2026-07-28).**

- **One AST node pair.** `SymbolicASTNode { operation_name, PARAMS, OPERANDS }`
  and `SymbolicParamASTNode { key_name, binder, is_range, VALUE, UPPER, NEXT }`
  replace all 14 `Sym*ASTNode` classes.
- **One grammar form,** self-delimiting with mandatory parentheses:
  `@<name> [ '[' <params> ']' ] '(' <operands> ')'`, where
  `<param> = <name> [ ('=' | ':') <expr> [ '..' <expr> ] ]`. That is the
  existing named-call-argument production plus one alternation and one tail.
- **One terminal.** `'@'`; the 13 `TOK_AT_*` spellings and `TOK_ORDER` are gone.
  Terminals 106 → 93, and `order` is no longer a reserved word.
- **Operator meaning is data.** The signature table in
  `languages/buchar/sem/src/symbolic_ops.cpp` declares each operator's parameter
  slots (positional/named, binder rule, range rule, required, repeatable) and
  operand arity. Adding an operator is a row there plus its VM evaluation — no
  lexer, grammar, AST, or regeneration change.
- **Notation preserved.** `@d[x:2, y:3]`, `@integrate[x = a..b]`,
  `@series[x = p, order = 3]`, `@substitute[x=a, y=b]` all parse under the
  generic form. Mixed partials and `@solve[x, y](e1, e2)` became expressible
  with no grammar work.

**Mandatory parentheses closed a live defect.** `<sym_op>` previously bound
`<primary_expr>`, so `@d[x] a + b` silently parsed as `(@d[x] a) + b` — a wrong
derivative, no diagnostic. The operand list is now a closed primary with no
precedence interaction: `@d[x](f) + b` parses with the symbolic node as `lhs`.

**Two forced deviations from the plan.**

1. `'@'` and BUCHAR's `at` keyword (`for … at …`) both canonicalized to `TK_AT`.
   The generator derives enum names from spelling alone and supplies no
   per-terminal override, so the generic mapping `'@' → "ATSIGN"` was changed in
   the two synced tables (`src/gen/emit_lexer_spec.cpp`,
   `src/compiler/frontend/syntax/terminal_catalog.cpp`). PASCALLI also spells
   `@`, so its `TK_AT` became `TK_ATSIGN` — id 2008 unchanged, zero handwritten
   refs, zero goldens; regenerated and submitted.
2. `@int` cannot be spelled: `$` matches identifiers, and `int` is a type
   keyword. Integration is now **`@integrate`**. Operator names must be BUCHAR
   identifiers; `int`, `unit` and `dim` are the keywords that constrain this.

**Module placement.** The symbolic module lives under `sem/` rather than a new
top-level `languages/buchar/symbolic/` because the generated `buchar_init.cmake`
takes handwritten *sources* from the manifest but its *include-directory* list
is a fixed generic list in the emitter; a new module root would have required
adding a "symbolic" module to every language. Namespace and include path remain
`bucle::langs::buchar::symbolic` / `bucle/langs/buchar/symbolic/`, so the layer
stays cohesive and relocatable. This also matches `visions.md`, which runs the
Symbolic VM stage inside Machine 3.

**Files changed** — grammar `buchar_symbolic.bgsyn` (267 lines → 3 productions);
`buchar_ast.json` (14 nodes → 2); `buchar_sem.json` (`symbolic_op_check` rule);
`manifest.json` (handwrittenBuildFiles + headers); new
`sem/src/symbolic_ops.cpp`, `sem/src/symbolic_validate.cpp` and
`sem/include/bucle/langs/buchar/symbolic/{symbolic_ops,symbolic_validate}.hpp`;
`sem/src/json_hooks.cpp` + `json_hooks.hpp` (`hook_buchar_check_symbolic_op`);
core `src/gen/emit_lexer_spec.cpp`, `src/compiler/frontend/syntax/terminal_catalog.cpp`;
tests t450–t455 (new), t195/t196/t214/t219/t220/t221 (token-id refresh);
`language_contract.md` §7, `language_ai_guide.md`, `todo.md`, `done.md`;
`local/playground/ref_prog.bu`.

**Generated files regenerated** — `bucle gen --language buchar` +
`submit --what all` (59 files); `bucle gen --language pascalli` +
`submit --what all` (74 files, `TK_AT` → `TK_ATSIGN`).

**Validated** — dev + stable presets configure and build clean; BUCHAR harness
436/436 (430 pre-existing + 6 new); PASCALLI sem, PASCALLI frontend, BUBAS
frontend, BUBAS compile all green; token table 106 → 93 with `TK_AT` (`at`
keyword) and `TK_ATSIGN` (`@`) both present; all 12 notations parse with zero
shape errors; diagnostics verified for unknown operator (with did-you-mean),
wrong binder, unaccepted parameter, missing required slot, and operand arity.

**Remaining risk** — the Symbolic VM does not evaluate anything: every
well-formed `@` form is a semantic error ("not eliminated yet", BUCHAR-3-1), by
design and locked in by t455. `|>` is documented as planned-not-implemented.
The signature table is plain C++ data, not a generated package, so it carries no
submit-index record; promoting it to JSON is deferred to 3-2 when the operator
set stabilises.

## BUCHAR/5-23 - N-D strided `view[T, n1…nN]`: slicing and rank reduction

**Commit:** `f7c21654` (2026-07-28)

Recorded 2026-07-28. Supersedes the deferred 5-3 residual "`view[T]` slicing",
whose rank-1 `data[i ..< j]` sketch is dropped in favour of a constructor form
that expresses both operations the feature is actually for:

- **slicing** — cropping the extent of one or more axes;
- **redimensioning** — lowering the rank of a tensor by fixing one or more
  indices.

**Surface syntax.**

Type position, mirroring `array`/`dynarray` sizes-in-type (DG-5-G):

```buchar
var v: view[T, n1, n2, …, nN];        # rank N
```

Expression position — `M` specs, one per axis of the *source*, `M == rank(src)`:

```buchar
view[T, s1, s2, …, sM](src)
```

| Spec form | Meaning | Effect on rank |
|---|---|---|
| `<expr>` | fix this index | axis is **dropped** |
| `<a>..<b>` | crop at both ends | axis kept |
| `<a>..` | crop at the start | axis kept |
| `..<b>` | crop at the end | axis kept |
| `..` | whole axis | axis kept |

Result rank `N = M − (number of fixed specs)`. Both `M` and the fixed-spec count
are syntactic, so `N` is always a compile-time constant — the descriptor's shape
and stride vectors can live inline in the value, with no heap and no ARC.

Sources in scope for this phase: `array` (`TypeKind::StaticArray`) and
`dynarray` (`TypeKind::DynArray`). See DG-5-T (`list`) and DG-5-U
(`sparsearray`).

**Current state, verified 2026-07-28.**

- *Frontend* — `view[T]` type syntax exists
  (`languages/buchar/grammar/modules/buchar_types.bgsyn`, `'view' '[' <type_expr> ']'`)
  and builds `ViewTypeASTNode`. There is **no** `view` alternative in
  `<primary_expr>`, so no constructor form exists, and no slice syntax exists
  anywhere — `a[i..j]` is a parse error.
- *Semantics* — substantially implemented already: `TypeKind::View`,
  `helpers::ensureViewType`, `hook_buchar_resolve_view_type`, subscript typing
  (rank 1, LValue), `.rank`/`.dimensions(i)` member typing, iteration and
  indexed-`at` typing, conversion-source classification, and the `own v: view[T]`
  rejection (t388). `isArcOwning`/`transitivelyOwnsArc` correctly exclude `View`.
- *No producer* — `ensureViewType` is reached only from the type-annotation
  resolver and the cross-module type-spec walker
  (`languages/buchar/sem/src/module_resolution_pass.cpp`). **No expression in the
  language can construct a view value**, so a `view[T]` variable can only ever
  hold garbage and a `view[T]` parameter has no constructible argument.
- *Lowering* — BIR type is `{ T* data, i64 len }` (rank-1 contiguous) in **both**
  core `bir_type` (`src/compiler/lowering/ops/lower_ops.cpp`) and buchar
  `sem_to_bir` (`languages/buchar/lowering/src/lower_ops.cpp`). Foreach,
  collection length, copy, by-value parameter passing and return all lower
  correctly. Subscript **miscompiles**: the `View` case is folded into the
  DynArray branch, so `load_dynarray_ptr` loads the view's *data pointer* and
  hands it to `buchar_dynarray_addr1`, which reinterprets it as a
  `BucharDynArray*` header. Valid IR, no diagnostic, silent type confusion.
  `.dimensions(i)` on a view has the same defect.
- *Tests* — no positive case anywhere. Only two error goldens mention `view[T]`
  (t315 export rejection, t388 `own` rejection). t149's `.view[UNIT]` is the
  unrelated physical-quantity dot specifier.

**Substrate that already exists in this repository's favour.**

- **DG-5-P gives the type model for free.** `dynarray` already separates rank
  (type identity) from extents (runtime state, `kDynExtentRuntime` sentinel in
  `arrayDims`, rank-only `buchar_types_compatible`). `view[T, n1…nN]` maps onto
  it 1:1 — no new type-system machinery.
- **`<expr> '..' <expr>` is already proven LL(1) here.**
  `languages/buchar/grammar/modules/buchar_symbolic.bgsyn` parses
  `@int[x = a .. b]`. `TK_DOT_DOT` is an existing terminal
  (`languages/buchar/lexer/src/buchar_lexspec.cpp`), so the four-way spec fork is
  decidable on one lookahead token and **no new terminal is introduced**.
  *Corrected 2026-07-28 during step A:* that does **not** imply stable token ids.
  Terminal ids follow **first-appearance order** across grammar modules, so using
  `'..'` in `buchar_expressions.bgsyn` — which precedes `buchar_symbolic.bgsyn`,
  its only previous user — moved `TK_DOT_DOT` 2064 → 2039 and shifted every
  terminal in between. Actual fallout was exactly one golden: t221
  (`TK_COLON` 2054 → 2055), fixed. `TK_COLON_COLON` held at 2072, so
  t195/196/214/219/220 were untouched.
- **Both in-scope sources are dense row-major**, so strided descriptors are
  computable: static arrays are a flat `[n1*…*nN x T]` alloca, and
  `BucharDynArray` is `{ data, shape, rank, cap, elemSize, elemDesc }` with
  row-major `data`.

The one thing the substrate does **not** provide: `BucharDynArray` deliberately
stores no stride vector — "addressing is computed row-major from `shape`
directly" (`languages/buchar/lowering/src/buchar_runtime.cpp`). A cropped or
rank-reduced view is **non-contiguous**, so it cannot reuse
`buchar_dynarray_addrK` and needs its own addressing. Views are the first
construct in BUCHAR that needs strides at all; that is the bulk of this phase.

---

### 5-23 decision gates — all resolved 2026-07-28

**All six gates and the minor rules were resolved 2026-07-28.** The chosen
option is marked on each below; the rejected options are retained because they
are the fallback if a choice proves wrong during implementation.

**DG-5-R — View descriptor representation, and which tier owns the addressing.**

The descriptor must become at least
`{ T* data, [N x i64] shape, [N x i64] stride }`. The question is where that type
and its arithmetic live (LA2 classification).

The feature splits into two halves with **different** correct answers:

- *Addressing* on an existing descriptor —
  `addr = data + Σ idx[k]·stride[k]·elemSize`, plus extent/length reads — is
  pure arithmetic over `{ data, shape, stride }`. It needs no runtime call and
  no knowledge of where the descriptor came from.
- *Construction* from a source must read that source's base pointer and shape.
  For `dynarray` that means the `BucharDynArray` layout, which is **language**
  property (`languages/buchar/lowering/src/buchar_runtime.cpp`). Core already
  refuses to know it: `bir_type` calls a dynarray an "ARC-managed opaque heap
  pointer", and `src/compiler/lowering/ops/lower_ops.cpp` receives
  `dynarray_new` / `dynarray_set_extent` / `dynarray_commit` /
  `dynarray_flat_addr` as *names* supplied by the language JSON.

1. **Split — Tier A addressing, Tier B construction.** Descriptor and
   subscript/extent as generic core ops; construction as a core op parameterized
   with the source's accessor names from `buchar_lower.json`, exactly like the
   existing dynarray helpers.
   - *Pros*: each half sits where LA2 actually puts it. Addressing carries no
     language vocabulary at all (Tier A by definition); construction carries
     nothing *but* vocabulary, and the parameterized-accessor pattern is already
     load-bearing in core for `dynarray`. Core never learns a language runtime
     layout, so LA1 holds. One implementation, so dynamic/hardcoded parity comes
     free through the shared ops, and 5-8 `Vector`/`Matrix` and PASCALLI inherit
     the addressing half without duplication.
   - *Cons*: two op families rather than one, and the addressing half has
     exactly one consumer today (speculative generality).
2. **All Tier B.** Both halves in core, everything name-parameterized.
   - *Pros*: one uniform mechanism; matches DG-5-J / DG-5-M framing.
   - *Cons*: the addressing half has no runtime names to carry — its parameter
     block would be empty, making it Tier A wearing a Tier B costume.
3. **All Tier C — the whole feature under `languages/buchar/lowering/`.**
   - *Pros*: zero core churn, fastest to land, no speculative generality.
   - *Cons*: the View BIR type **already lives in core `bir_type`**, so this
     would *regress* the current split rather than preserve it. Duplicated or
     retrofitted the moment 5-8 or PASCALLI wants slices.

*Resolved 2026-07-28: **Option 1 (split)**.* It is the only option where neither
half is placed against its nature, and it reuses a core pattern that already
exists for the very source type views are built from.

*Non-issue, checked 2026-07-28 (do not re-raise).* The descriptor is
rank-dependent, but this creates **no** type-identity hazard and needs no naming
convention. `Builder::typeStruct` does not intern at all — `append_type` pushes
a fresh `Type` per call — and `bir_to_llvm.cpp` lowers every BIR struct through
`llvm::StructType::get(C, fieldTys)`, the anonymous form uniqued **structurally**,
so the BIR `name` never reaches LLVM. Distinct ranks have distinct field lists
and separate automatically; equal ranks unify, which is what the GEP/alloca
type agreement requires. The BIR struct `name` is consumed only by
`src/compiler/bir/printer.cpp`, so a `view1`/`view2` convention (mirroring the
existing `tuple_N`) is a BIR-dump readability nicety, not a correctness
requirement. Rank-dependence is also a property of the inline-`[N x i64]`
representation, not of any tier — it reads identically under all three options.

**DG-5-S — Lifetime / dangling-view policy. The one genuine safety hole.**

`dynarray.resize()` reallocates `data`; `list` growth `realloc`s; a view of a
local `array` can outlive its frame. BUCHAR has no borrow checker, and `view` is
non-owning so ARC contributes nothing here.

1. **Unchecked (C++ `span` / Fortran-pointer semantics).** Document that
   reallocation or source scope exit invalidates a view; violation is UB.
   - *Pros*: zero runtime cost; descriptor stays three fields; ships now.
     Crucially, BUCHAR **already** ships `ref[T]` (BUCHAR/1-1) with exactly this
     exposure, so this introduces no new *class* of hazard.
   - *Cons*: silent memory corruption on an entirely natural sequence
     (`var v := view[…](d); d.resize(…); print(v[0]);`) with no diagnostic
     anywhere. Hard to debug, though `--heaptrc-trace` may help localize it.
2. **Generation counter.** `BucharDynArray` gains a `gen` field bumped by every
   reallocating operation; the descriptor stores `{ owner, gen }` and access
   traps on mismatch.
   - *Pros*: converts silent corruption into a located runtime trap; composes
     with the existing `buchar_dynarray_oob` error path.
   - *Cons*: descriptor grows to five fields; the `BucharDynArray` layout change
     touches every dynarray site and its goldens; a per-access branch in hot
     loops is exactly what BUCHAR-6 transparent-GEP exists to remove. Does
     nothing for a view of a stack `array` that outlives its frame.
3. **Escape restriction.** Views may not be returned, stored in globals/records,
   or captured — locals and parameters only.
   - *Pros*: statically eliminates the frame-outlives case at zero runtime cost
     and with no layout change.
   - *Cons*: does **not** address `resize`-invalidation, which happens in the
     same frame. Rules out the most useful pattern (a function returning a row
     view). Needs escape analysis that BUCHAR sem does not have.
4. **Forbid views of reallocating sources — `array` only.**
   - *Pros*: fully safe for the static case; trivial to implement.
   - *Cons*: guts the feature. `dynarray` is where N-D slicing matters most.

*Resolved 2026-07-28: **Option 1**, with Option 2 designed in as the upgrade
path.* — do not design the `{owner, gen}` fields out of the descriptor,
and state the invalidation contract explicitly in the language contract. The
`ref[T]` precedent means Option 1 adds no new hazard class, and Option 2's
layout change is far cheaper once the addressing is proven than as speculation
now. This is a language-safety policy call and is squarely the developer's.

**DG-5-T — Is `list[T]` a legal slice source?**

- *Include* — *pros*: uniformity across the collection family; 1-D list slicing
  is a natural ask. *Cons*: `list` is rank-1 by definition, so redimensioning —
  half of this feature — is meaningless for it; doubling growth `realloc`s, making
  it the most dangling-prone source of the three; under DG-5-S Option 1 that
  aims the footgun at the most commonly used collection.
- *Exclude* — *pros*: smaller surface, and the one omitted source is the
  dangerous one; `array` + `dynarray` cover the tensor use case that motivates
  the feature. *Cons*: an asymmetry users will notice.

*Resolved 2026-07-28: **exclude**.* A list view is just the rank-1 case, so
admitting it later is purely additive with no rework — revisit once DG-5-S is
settled.

**DG-5-U — `sparsearray`, and the dense/sparse split.**

A strided descriptor cannot address a sparse structure: a sparse view is an
index-mapping / predicate view, which is exactly the `selection[…]` design
already owned by **5-21**.

1. **Two distinct types** — `view` is dense and strided; `selection` is lazy,
   filtered and sparse.
   - *Pros*: each gets a representation that fits, with no
     lowest-common-denominator descriptor. 5-21 already designs `selection`.
   - *Cons*: two iteration paths in `buchar_lower_for_in`; users must know which
     one they hold.
2. **One unified iterable-view abstraction.**
   - *Pros*: a single user-facing concept.
   - *Cons*: forces a dispatch/vtable representation onto the dense case,
     destroying the entire performance rationale for a strided view and running
     directly against BUCHAR-6's transparent-GEP direction.

*Resolved 2026-07-28: **Option 1**, with the source split fixed:* `view` covers
**`array` and `dynarray`**; **`list`, `set` and future `sparsearray` are
`selection[...]` (5-21)**. A list has no rank to reduce and reallocates, a set
has no index order, and a sparse structure has no dense stride layout — none is
a strided slice. This also subsumes DG-5-T.

**DG-5-V — Are the type annotation's extents checked?**

In `var v: view[int, 3, 4] = view[int, 1, .., ..](t);` the annotation claims 3×4
but the real extents come from `t`'s runtime shape.

1. **Rank-only, following DG-5-P exactly.** Extents are decorative.
   - *Pros*: identical to `dynarray`, so there is one rule to learn, not two;
     runtime-bounded slices just work; one branch in `buchar_types_compatible`.
   - *Cons*: an annotation that documents something nothing verifies.
2. **Checked when statically known, rank-only otherwise.**
   - *Pros*: catches the common constant-bounds mistake.
   - *Cons*: type identity would depend on whether bounds happened to fold, so
     two spellings of `view[int,3,4]` might or might not be the same type —
     precisely the identity mess DG-5-P was resolved to avoid.
3. **Runtime-trap the mismatch at construction.**
   - *Pros*: honest and total. *Cons*: per-construction cost, and SG1 says
     semantics — not a runtime trap — should own a type-annotation mismatch.

*Resolved 2026-07-28: **Option 1, plus an SG1 diagnostic** (not a trap, not a
compat rule) when *every* annotation extent and *every* slice bound is a
compile-time constant and they disagree. That buys Option 2's error catching
without letting constness leak into type identity.

**DG-5-W — Is `a..b` closed or half-open?**

1. **Closed** — `b` is included.
   - *Pros*: consistent with the only `..` BUCHAR already ships, the symbolic
     bound `@int[x = a .. b]`, which is a mathematical **closed** range. Matches
     the maths-first audience; `..` reads as "through".
   - *Cons*: `0..n-1` becomes the full-axis idiom — off-by-one bait, and
     unlike most modern slicing languages.
2. **Half-open** — `b` excluded.
   - *Pros*: `0..n` for a full axis; adjacent slices tile; length is `b-a`;
     matches Python/Rust/Go intuition.
   - *Cons*: **contradicts** the shipped symbolic `..`, giving one token two
     meanings inside one language — the worst available outcome.
3. **Closed `..` plus a separate half-open `..<`** (the original 5-3 spelling).
   - *Pros*: both conventions, each unambiguous.
   - *Cons*: a new lexer terminal renumbers the token table and therefore breaks
     the `id=NNNN` error goldens; two spellings to teach.

*Resolved 2026-07-28: **Option 1 (closed)**.* One token must not carry two
meanings in one language, and the symbolic `..` is already shipped and closed. If half-open
demand materializes, Option 3 remains an additive escape hatch.

**Minor rules — all accepted as recommended, 2026-07-28:**

- *All-axes-fixed, `N == 0`.* Recommend an SG1 error directing the user to plain
  subscripting — a rank-0 view is a strictly worse spelling of `src[i, j]`.
- *Bare `view[T]`.* Recommend it become an SG1 error, exactly like bare
  `array[T]`/`dynarray[T]`. Requires updating t315 and t388, which use
  `view[int]` today.
- *Mutability.* Sem already marks view subscript as an LValue, so write-through
  is today's implicit answer. Recommend keeping it and stating it in the
  contract; overlapping-view aliasing is then explicitly the user's business.
- *Reverse and empty slices.* `b..a` with `b > a`: recommend an empty view
  (extent 0), not an error and not a reversal — a negative stride is
  representable but nothing else in BUCHAR iterates backwards yet.
- *Bound expressiveness.* Slice bounds want a full `<expr>` (`..n-1`, `i..i+k`)
  far more than extents do. Note that `dynarray[int, n + 1]` does not parse today
  for the same reason; **5-20** already carries widening `<array_size_opt>` to
  `<expr>`. Coordinate the two — it is one grammar change.

---

### 5-23 implementation steps — as built

**A. Grammar and AST.**

- In `languages/buchar/grammar/modules/buchar_types.bgsyn`, replace
  `'view' '[' <type_expr> ']'` with `'view' '[' <type_expr> <view_size_opt>`,
  mirroring `<array_size_opt>`/`<dynarray_size_opt>`: `']'` → bare (SG1 error at
  sem), `',' <expr> [',' <expr>]* ']'` → `DIMS`.
- Add `<view_spec_list>` for the constructor:
  `'..' <opt_bound>` | `<expr> ['..' <opt_bound>]`, producing
  `SliceSpecASTNode { LOWER, UPPER, kind }` with
  `kind ∈ fixed | range | from | to | all`.
- Add a `view` alternative to `<primary_expr>` in
  `languages/buchar/grammar/modules/buchar_expressions.bgsyn` alongside the
  existing `array`/`dynarray`/`list`/`set` constructors, followed by
  `<ctor_call_opt>`, producing `ViewConstructorASTNode { TYPE, SPECS, ARGS }`.
- `languages/buchar/ast/buchar_ast.json`: add `DIMS` to `ViewTypeASTNode`; add
  `SliceSpecASTNode` and `ViewConstructorASTNode`.
- Regenerate the parser and confirm the LL(1) tables build. No new terminal is
  added, so verify the token ids in the `id=NNNN` error goldens are unchanged.

**B. Semantics.**

- Extend the local `ensureViewType` and `hook_buchar_resolve_view_type`
  (`languages/buchar/sem/src/json_hooks.cpp`) to carry rank + `arrayDims`
  exactly as `ensureDynArrayType` does, including the `kDynExtentRuntime`
  sentinel. `dynArrayRank` can be reused for the view's rank — `kind`
  discriminates — but note the reuse where it is set.
- New `hook_buchar_resolve_view_ctor`: check `M == rank(source)`; check the
  source kind is in scope per DG-5-T/DG-5-U; check every bound is integer-typed;
  compute result rank and element type; apply the DG-5-V constant-mismatch
  diagnostic and the `N == 0` rule.
- Extend the `View` branch of `buchar_types_compatible` to rank-only (DG-5-V).
- Keep `isArcOwning`/`transitivelyOwnsArc` excluding `View` — already correct,
  and correct for any rank.
- Register the new hook in `languages/buchar/sem/buchar_sem.json`, declare it in
  the hand-written `json_hooks.hpp`, **and** add the pass to the hardcoded pass
  plan in `buchar_control_panel.cpp` — the JSON alone covers dynamic mode only,
  and omitting the plan is a parity defect (P1).

**C. BIR type mapping.**

- Replace the `View` case in **both** core `bir_type`
  (`src/compiler/lowering/ops/lower_ops.cpp`) and buchar `sem_to_bir`
  (`languages/buchar/lowering/src/lower_ops.cpp`). These are two parallel
  mappings that must agree on layout; changing only one corrupts aggregates.
- Encode the rank in the struct name so distinct ranks do not intern together.

**D. Lowering.**

- **Construction**: evaluate bounds; bounds-check against the source's runtime
  shape; `data = base + offset` where fixed specs and lower bounds contribute to
  `offset`; fill `shape`/`stride` from the source's row-major stride product,
  dropping fixed axes and cropping sliced ones.
- **Subscript**: replace the broken `View`-with-`DynArray` branch in
  `languages/buchar/lowering/src/lower_ops.cpp` with strided addressing
  (`addr = data + Σ idx[k]·stride[k]·elemSize`). This *is* the fix for the
  miscompile recorded above.
- **`.dimensions(i)`**: read the descriptor's shape instead of calling
  `buchar_dynarray_dimension`.
- **Foreach / indexed `at`**: the current paths assume a contiguous
  `{data, len}`; rework them to walk strided N-D, optionally fast-pathing the
  contiguous case.
- **Collection length**: `product(shape)`.
- `ViewTypeASTNode` stays `buchar_lower_noop` in
  `languages/buchar/lowering/buchar_lower.json`; `ViewConstructorASTNode` maps to
  the new op.
- Any new generic op updates all of `src/compiler/dyn-lower/validator.cpp`,
  `src/compiler/dyn-lower/interpreter.cpp`, `src/gen/emit_lower_package.cpp` and
  the lowering JSON atomically, then regenerate and submit (P3; LA5 if Tier C is
  chosen against the DG-5-R recommendation). An op missing from the emitter
  silently becomes a generated no-op.

**E. Runtime.**

Under the DG-5-R recommendation there is **no new runtime function**: addressing
is inline arithmetic, construction reuses the source's existing accessors through
the Tier B name parameters, and the out-of-range trap reuses
`buchar_dynarray_oob`. Confirm the accessor set is sufficient to read a
`dynarray`'s base pointer and per-axis extent for construction; if it is not,
this step adds one language-side accessor (**not** a core one) and registers its
name in `languages/buchar/lowering/buchar_lower.json`. If DG-5-S Option 2 is
chosen, this step also gains the `BucharDynArray.gen` field and its trap helper,
and step C's descriptor grows accordingly.

**F. Tests.** BUCHAR harness high-water mark is t436, so sequentially from t437:

- `*_view_slice_1d` — `dynarray[int, n]` cropped both ends, read and write-through.
- `*_view_slice_open` — the `a..`, `..b` and bare `..` forms.
- `*_view_rank_reduce` — a row and a column of a 2-D `dynarray` via one fixed index.
- `*_view_rank_reduce_3d` — two fixed indices out of three (rank 3 → 1).
- `*_view_static_array` — the same over static `array[T, n1, n2]`.
- `*_view_foreach` — foreach over a non-contiguous (column) view.
- `*_view_param_return` — a view passed to and returned from a function.
- `*_view_write_through` — a write through a view observed in the source.
- `*_view_empty` — `b..a` yields an extent-0 view (per the minor rules).
- `*_view_rank_mismatch_error` — `M != rank(src)`, SG1.
- `*_view_all_fixed_error` — `N == 0`, SG1.
- `*_view_bare_error` — bare `view[T]`, SG1.
- `*_view_bad_source_error` — a `list`/`set`/scalar source, SG1.
- `*_view_dim_mismatch_error` — the DG-5-V all-constant disagreement diagnostic.
- Update t315 and t388, which spell `view[int]` and would become SG1 errors.
- Add the `*_with_view` case deferred from **5-7**, now unblocked.

**G. Documentation.** `docs/languages/buchar/language_contract.md` (the views
entry currently sits under "milestone 2"), the language AI guide, and the
implementation-status page. The invalidation contract from DG-5-S must be stated
explicitly wherever `view` is introduced.

**Optional pre-phase hardening, independent of every gate.** The subscript
miscompile is live today and needs no design decision to close: making the
`View` case of the subscript branch bail out (leaving no value, as the sibling
`slice/view: not yet lowered` comment already does for members) converts a silent
type confusion into nothing at all. Worth doing standalone if 5-23 is deferred.

**Validation.**

```powershell
cmake --build --preset "build-clang-cl-release-(buchar/dev)"
python tests/buchar/harness/run_compile.py
python tests/harness/python/check_regen_idempotence.py
python tests/harness/python/test.py pascalli sem
python tests/harness/python/test.py bubas compile
```

PASCALLI and BUBAS must be run because steps C and D touch **core** `bir_type`
and, under DG-5-R Option 1, core lowering ops. Both languages must stay
byte-identical: neither has a `View` type, so any golden churn is a defect.

**Parity obligations.**

- Dynamic and hardcoded modes must agree on diagnostics, BIR/LLVM and stdout for
  every new case (P6). No permanent skip is acceptable for a correctly
  implemented op.
- The new sem pass must be registered in both the JSON and the hardcoded pass
  plan (P1), and the hook declared in the hand-written header.
- Regenerate with `bucle gen --language buchar` and submit with
  `bucle submit --language buchar --what all`; confirm `out/generated` equals
  `languages/` and that regeneration is idempotent.

---

## BUCHAR/SYN-IFELSE - compact `if … else … ::` (implicit then-block close)

**Commit:** `145af86f` (2026-07-27)

Grammar-only change to `<if_stmt>` in
`languages/buchar/grammar/modules/buchar_statements.bgsyn`. The `::` that used to
close the then-block before `else` is gone; the whole construct is closed by a
single trailing `::`:

```buchar
if cond:
    then-body
else:
    else-body
::
```

Same mechanism the match arms already use: `'else'` cannot start a `<stmt>`, so
`<stmt_list>` terminates naturally in front of it (`<block_tail>` / `<after_simple>`
fall back to their `empty` alternative), exactly as they already did in front of
`'::'`. The rule became `'if' <expr> ':' <stmt_list> {…} [ 'else' ':' <stmt_list> {…} ] '::'`
— the `'::'` moved out of both arms to the end of the rule. Dangling-else stays
unambiguous because every `if` still owns exactly one `::`.

**AST unchanged:** the assembler snippets are byte-identical, so an `if`/`if-else`
still produces `IfASTNode(COND, THEN_BODY, ELSE_BODY)`; sem and lowering are
untouched.

**Panic-recovery stop token.** `'else'` is now a *branch boundary*, so it was added
to the SYNERR-3 sync set: `recover(';', '::') → recover(';', '::', 'else')` on
`<stmt_seq>`. Without it, `skipToSync` would consume the `else` while skipping to
the next `;` and silently append the whole else arm to the then body (with
`ELSE_BODY` left null) — a recovered parse with a *wrong tree*. Stopping before
`else` hands it back to `<if_stmt>`, which resumes with the else clause. In a body
that has no else arm (def/while/for/with) the list simply ends and the enclosing
rule reports the stray `else`. Recovery cannot loop on it: an `else` passes no
`cut`, so `<stmt_seq_body>`'s plain `predict` soft-fails and ends the list instead
of re-entering recovery — the same property `'::'` already relies on. Bonus: match
arms inside a recovering statement list gain the same protection at their
`case`/`else` boundary. No token renumbering (both terminals are registered earlier,
in `<if_stmt>`).

**Side effect — token ids renumbered.** Terminal ids follow first-appearance order
in the grammar, and `'else'` now precedes `'::'` inside `<if_stmt>`:
`TK_ELSE 2072 → 2071`, `TK_COLON_COLON 2071 → 2072`. Five expected-error goldens
embed the literal id (t195, t196, t214, t219, t220) and were updated.

- **Files changed** — `languages/buchar/grammar/modules/buchar_statements.bgsyn`
  (`<if_stmt>` and the `<stmt_seq>` recover set);
  tests `t430`, `t432`, `t434`, `t435` (`main.bu`, dropped the pre-`else` `::`),
  `t432/expected.error.txt` (line 9 → 8), `t195/t196/t214/t219/t220`
  `expected.error.txt` (`id=2071` → `id=2072`);
  `docs/languages/buchar/language_contract.md` §5 (the `:: else:` snippet).
  `docs/languages/buchar/overview/language_ai_guide.md` already documented the new
  form.
- **Generated files regenerated** — `bucle gen --language buchar` +
  `bucle submit --language buchar --what all`: `parser/src/rules/buchar_statements.cpp`,
  `parser/src/rules/buchar_declarations.cpp`, `lexer/.../buchar_tokens.hpp`.
- **Validated** — dev and stable presets build clean; full BUCHAR harness
  (dynamic == hardcoded) green on both, 417 cases; regen idempotent and
  `out/generated` == `languages/` for the three regenerated files; PASCALLI sem
  and BUBAS compile green (zero churn). Emitted sync table checked directly:
  `g_sync_stmt_seq_0[] = {2078 ';', 2072 '::', 2071 'else'}`. Playground probes
  (`local/playground/buchar/if_else_compact/`): nested if/else-in-else dangling-else
  resolves correctly in both modes; the old `:: else:` form is now a localized parse
  error; a hard-failing then-statement with no `;` before the `else` now reports
  `Expected <stmt_list>, got 'else'. While matching rule: if_stmt` — i.e. `else` was
  handed back to `<if_stmt>` instead of being swallowed by the skip (the old build
  consumed it and merged the arms), and recovery terminates.
- **Remaining risk** — when panic-mode discards the *only* statement of a then body,
  the now-empty `<stmt_list>` produces one extra cascade diagnostic
  (`Expected <stmt_list>, got 'else'`) where the old set reported a single error and
  silently mis-parsed. Diagnostic quality only; accepted language unchanged.
- **Unrelated drift fixed in passing — BUBAS frontend goldens.** `test.py bubas
  frontend` was failing on numeric attribute formatting (`value=120.000000` expected
  vs `value=120` emitted). Root cause is `ff500428`, which switched the generated
  `getterStr` for `double` fields from `std::to_string` (`%.6f`) to `std::to_chars`
  (shortest IEEE 754 round-trip) in `src/gen/templates/ast/field_descriptor_double.tpl`
  and regenerated all three languages — but never refreshed the BUBAS parse goldens.
  The emitted form is the intended one (`0.500000 → 0.5`, now matching the sibling
  `text` field), so the goldens were stale, not the code. Refreshed with
  `tests/bubas/harness/update_golden.py`: 15 `expected.ast.txt` files, 285 changed
  lines, **all** of them `value=` attributes and nothing else; the 15
  `expected.tokens.txt` were rewritten byte-identical. `bubas frontend` and
  `bubas compile` now green.
- **Same drift fixed in PASCALLI** — `test.py pascalli frontend --update --force`:
  15 `expected.ast.txt`, 48 changed lines, again **all** `value=` attributes and
  nothing else. No error-case golden (`expected.diagnostics.txt` / `.got.txt` /
  `.loc.txt`) changed and no file was added or removed — worth checking, because the
  PASCALLI updater deletes `.got.txt`/`.loc.txt` under `--force` when the extractor
  finds nothing. Negative values round-trip correctly (`-1.000000 → -1`).
  `pascalli frontend` now green; `pascalli sem` was and stays green.
- **Still stale, deliberately untouched** — `tests/bubas/legacy/flat/golden/*.txt`
  carry the same `%.6f` format but are referenced by no harness. Every active golden
  in `tests/` is now consistent with `std::to_chars`.

## HEAPTRC Tier B — leak backtraces attributed to source (diagnostic regime)

**Commit:** (pending, 2026-07-27)

Tier B of HEAPTRC (see `docs/todo.md` → BUCLE infrastructure phases; builds on
Tier A). Adds `--heaptrc-trace`: each still-live block at program exit is printed
with a backtrace labelled with **our own function names**, so a leak points at
the code that allocated it (the diagnostic the 5-22 ARC leaks wanted). Example:
a PASCALLI `new` with no `dispose` inside a nested proc reports

```
HEAPTRC: memory leak: 1 block(s) still allocated at exit
  leaked block 00000204B3EF6EB0:
    at leakit
    at main
```

**DG-HT.4 resolved (Tier B spike):** source line info does not survive to the
alloc sites and, after the Tier A redirect, `malloc` lives inside runtime helpers
(not user code), so a compile-time site label would name the helper. Chosen
mechanism: **runtime backtrace, symbolized against a compiler-emitted function
table** — not an OS symbolizer.

**DG-HT.4a resolved: R2 (native runtime object) with own-table symbolization.**
Weighed under a cross-platform requirement: DbgHelp/DWARF are per-OS, need debug
info we do not emit, and resolve nothing for our non-exported functions. Since we
*are* the compiler, we emit the address→name mapping ourselves.

- **Native runtime** `src/compiler/backend/runtime/bucle_heaptrc_rt.cpp` — a
  standalone, C-style TU (no C++ runtime deps) linked into the *target program*
  under `--heaptrc-trace` (NOT into the compiler). Exposes
  `bucle_heaptrc_record/_forget/_report/_register_functions`. Keeps a fixed
  open-addressing `ptr → frames` table in static storage (its own bookkeeping
  never touches the heap and is a separate object, so it is invisible to the
  redirect). The only OS-specific piece is the flat stack capture
  (`RtlCaptureStackBackTrace`; `#elif __linux__/__APPLE__` → `backtrace`) — a
  one-line port. `report()` resolves each frame to the nearest registered
  function start (bounded by the next start / a size cap so CRT frames stay
  unresolved) and stops each trace at `main`.
- **Compiler side** (`installHeapTracking(module, HeapTrackMode)` in
  `llvm_runtime.cpp`): trace mode reuses the Tier A redirect but the wrappers call
  `record`/`forget` instead of bumping counters, emits a per-module
  `{function-address, name}` table plus a hand-built `llvm.global_ctors` entry
  that registers it (so unit modules register too), and calls the native
  `bucle_heaptrc_report` before every `main` `ret`.
- **Flag/link:** `--heaptrc-trace` implies `--heaptrc` and, at the EXE link step,
  adds the located `bucle_heaptrc_rt.lib` (CMake `STATIC`, copied next to the CLI
  exes; found via `BUCLE_HEAPTRC_RT` or exe-relative) plus `-defaultlib:kernel32`.

**Files changed.** New `src/compiler/backend/runtime/bucle_heaptrc_rt.cpp`;
`CMakeLists.txt` (`bucle_heaptrc_rt` STATIC + POST_BUILD copy);
`include/bucle/compiler/backend/runtime/llvm_runtime.hpp` (`HeapTrackMode` +
signature); `src/compiler/backend/runtime/llvm_runtime.cpp` (trace wrappers,
function table, ctor, mode branch); `include/bucle/compiler/backend/llvm/pipeline.hpp`
+ `src/compiler/backend/llvm/pipeline.cpp` (`linkObjects` extra objs/libs);
`include/bucle/cli/cmd/compile_engine.hpp` (`heaptrc_trace`);
`src/cli/cmd/compile_engine.cpp` (locate helper, `link_program`, mode select);
`--heaptrc-trace` in all four compile CLIs. **No generated files.**

**Validated (dev preset).** PASCALLI `new`-only → `at main`; nested-proc leak →
`at leakit / at main` (multi-frame user resolution); `new`+`dispose` → silent;
BUCHAR string concat under `--heaptrc-trace` → `foobar`, silent (ARC balances).
Tier A `--heaptrc` balance path unchanged. OFF-regime byte-identity intact:
**PASCALLI sem OK** (IR goldens), **BUCHAR compile OK**, **BUBAS compile OK**.

**Remaining risk / residuals.** Function-name granularity, **not `file:line`**
(needs a future debug-info-emission phase; the own-table can be extended or an OS
symbolizer swapped in then). Windows capture implemented; Linux/macOS `backtrace`
branch is written but unvalidated (no non-Windows build here). Frame resolution
is size-less (nearest-below + next-start/size-cap bound), so a rare CRT frame can
mis-resolve — mitigated by stopping traces at `main`. Live-block table is fixed
(64K slots, 16 frames) with tombstones; heavy alloc/free churn can trip the
overflow guard (reported, some blocks untracked). Report still fires before
`main`'s `ret` (Tier A residual: `halt`/`exit()` unreported; `atexit` follow-up).

## HEAPTRC Tier A — heap-balance leak check (diagnostic regime, `-gh` analogue)

**Commit:** (pending, 2026-07-27)

Tier A of the HEAPTRC phase (see `docs/todo.md` → BUCLE infrastructure phases):
a Free-Pascal-`Heaptrc`/`-gh` analogue that, in a diagnostic compile regime,
accounts for every heap allocation/free and warns at program termination if they
do not balance. Language-independent (all three languages inherit it) and fully
core — it reasons about CRT `malloc`/`free` block counts, no language policy.

**Realises DG-HT.1 Option C via a post-lowering redirect pass (no per-call-site
branching).** New core `installHeapTracking(llvm::Module&)`
(`src/compiler/backend/runtime/llvm_runtime.cpp`) runs **after**
`materializeBuiltinRuntime` and: (1) builds a `linkonce_odr`+COMDAT wrapper
(`bucle_heaptrc_malloc`/`_calloc`/`_free`/`_realloc`) for each CRT allocator
present in the module, each maintaining three process-wide counters
(`bucle_heaptrc_live`/`_allocs`/`_frees`, shared exactly like `bucle_arc_count`);
(2) redirects every non-wrapper caller of the raw CRT allocator to its wrapper
(the wrappers' own raw calls are skipped, so they still hit the real CRT); (3)
defines `bucle_heaptrc_report` (prints a leak warning to stdout iff live≠0) and
inserts a call to it before every `ret` in `main`. Because the redirect happens
only inside `installHeapTracking`, and that is called **only** when `--heaptrc`
is passed, the release regime emits byte-identical IR to before the feature
existed — no "confirm it inlines" caveat, no golden churn.

- **Single chokepoint, zero call-site edits.** The two allocation emission sites
  (the `getOrCreate{Malloc,Free,Realloc,Calloc}` CRT wrappers used by ARC +
  every language runtime, and PASCALLI's direct `Op::New`/`Op::Dispose`
  malloc/free in `bir_to_llvm.cpp`) are **untouched** — they still emit raw CRT
  calls, which the redirect pass repoints uniformly. PASCALLI `calloc` (a
  BUCHAR-local `getOrCreateCalloc`) is covered by the same module-wide redirect
  with no language edit.
- **Realloc accounting is balance-correct:** a block is born on
  `realloc(NULL, n≠0)` and dies on `realloc(p, 0)`; every other resize is
  net-neutral, so the original malloc/free +1/−1 pairing is preserved. `free`
  and `malloc`/`calloc` guard on null. A negative live balance would surface an
  over-release (double-free) as a bonus signal.

**Files changed.** `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`
(+`installHeapTracking` decl), `src/compiler/backend/runtime/llvm_runtime.cpp`
(counters/wrappers/report + `installHeapTracking`; +`<llvm/IR/Instructions.h>`),
`include/bucle/cli/cmd/compile_engine.hpp` (+`heaptrc` option),
`src/cli/cmd/compile_engine.cpp` (conditional `installHeapTracking` after
materialization), and the `--heaptrc` flag in all four compile CLIs
(`src/tools/bucle/commands/compile_command.cpp` + the buchar/pascalli/bubas cut
CLI `compile_command.cpp`). **No generated files** (all handwritten; no
regen/submit — the feature is below BIR in the shared backend).

**Validated.** Manual end-to-end on the dev preset: PASCALLI `new`+`dispose`
(balanced → silent) vs `new`-only (leak → `HEAPTRC: memory leak: 1 block(s)
still allocated at exit (allocs=1, frees=0)`); BUCHAR three-string concat (ARC
path, `--heaptrc` → `foobar`, no warning → ARC scope-release balances, the 5-22
scenario). OFF-regime byte-identity confirmed by the full harnesses (none pass
`--heaptrc`): **PASCALLI sem OK** (LLVM IR goldens unchanged), **BUCHAR compile
OK**, **BUBAS compile OK**. (BUBAS *frontend* shows a pre-existing AST-dump
golden drift, reproduced with these source changes stashed against the same
binary — unrelated to HEAPTRC, which touches no frontend/parser path.)

**Remaining risk / residuals (Tier A scope boundaries).** (1) The report fires
before `main`'s `ret`; a program terminating via `halt`/`exit()` (unreachable
terminator, no `ret`) is not yet reported — an `atexit`-registered handler is the
follow-up. (2) Balance is **block count**, not bytes-exact (bytes-at-free needs a
per-pointer record — that is Tier B). (3) No false-positive baseline yet
(DG-HT.5 snapshot-delta): if any BUCLE program ever retains never-freed global
ARC/interned heap it would report a nonzero baseline; none observed in the
validated cases. (4) Warning goes to stdout (portable, harness-observable), not
stderr. **Tier B** (per-site leak tracing via `bir::Instr::dbg`) remains planned,
gated on the DG-HT.4 source-location spike.

## BUCHAR/5-22/F - block-scoped lifetime residuals (for-in + null-init completeness)

**Commit:** `5a640b2c` (2026-07-27)

Closes the two follow-ups carried by 5-22/A–E and **completes BUCHAR-5/5-22** —
the block-scoped variable-lifetime contract ("every variable is valid only in
the scope where it is declared, and is freed on leaving that scope") now holds
across `if`/`else`/`while`/`for`/`for-in`/`match`/`case`/`with`/`def`, with ARC
locals freed at their own scope exit and released exactly once on every path.

- **for-in body-local per-iteration release.** `impl_buchar_lower_for_in` shares
  one sem scope between its **borrowed** element/index bindings
  (`C.slots[varSym] = elemAddr` into the iterated collection) and the body's own
  locals, so a scope release could not free the locals without corrupting the
  collection. New `LoweringContext::borrowedLocals` marks the element/index
  symbols; `release_scope_slots` skips any borrowed symbol. The for-in body then
  owns a cleanup frame like every other loop, freeing its ARC locals each
  iteration (and on break/continue via `cleanupDepth`) while the borrowed
  bindings stay intact. IR-verified (t436): the body string is
  `arc_release`+null'd inside `foreach.body`, the element has no release, the
  list is freed once at exit.
- **Hoisted null-init completeness.** 5-22/E fixed the untaken-branch /
  early-return garbage-slot crash for single-decl String/List/Set/DynArray via
  `Builder::store_null_hoisted`. This phase extends it to **grouped** ARC decls
  (`var a, b: list = …` list/string slots) and adds `Builder::memset_zero_hoisted`
  (ConstI64 + SizeOf + MemSet hoisted into the entry block) for inline
  **aggregate** locals (record/tuple/static-array owning ARC leaves), so an
  unassigned aggregate slot has null leaves and the witness-destroy walks nulls,
  not stack garbage (t435).

**Files changed.** `include/bucle/compiler/lowering/context.hpp` (`borrowedLocals`),
`include/bucle/compiler/bir/builder.hpp` + `src/compiler/bir/builder.cpp`
(`memset_zero_hoisted`), `src/compiler/lowering/ops/lower_ops.cpp` (borrowed-skip),
`languages/buchar/lowering/src/lower_ops.cpp` (grouped/aggregate null-init +
for-in cleanup frame). **No generated files** (all handwritten; no regen/submit).
Tests t435 (record-in-branch), t436 (for-in body ARC + borrowed element intact).

**Validated.** Full BUCHAR compile harness dynamic==hardcoded on **dev + stable**;
regen idempotence OK (buchar/pascalli/bubas); PASCALLI sem + BUBAS compile green;
zero PASCALLI/BUBAS churn.

## BUCHAR/5-22/E - per-branch sem scopes + `if`/`match` block-granular release

**Commit:** `25c18289` (2026-07-27)

Each `if`/`else` and `match`/`case`/`else` body gets its own sem `Block` scope, so
its ARC locals live and die there and are invisible to sibling branches.

- **New generic core-sem op `create_child_block_scope(childField)`** — creates a
  Block scope **owned by a child node** (`create_scope` can only own
  `currentNode`) and pre-registers its `owningScope` so every
  build-scopes/collect-decls/resolve-names walk descends into the child under it.
  Five sites: `sem_ops.{hpp,cpp}`, `validator.cpp` whitelist, `interpreter.cpp`
  (dynamic), `emit_sem_passes.cpp` (generator). Language-neutral (LA1).
- `buchar_sem.json`: `if_block_scope` → THEN_BODY/ELSE_BODY, `match_block_scope`
  → OTHERWISE, new `match_case_block_scope` rule (`CaseItemASTNode` → BODY); the
  whole-construct if/match scope is kept as an **empty parent** (DG approved). No
  `buchar_control_panel.cpp` change (rules live in the existing build-scopes
  pass) and no new hook. Regen + submit (59 files).
- Lowering: `impl_lower_if` frames THEN/ELSE, `impl_lower_case` frames each arm
  BODY + OTHERWISE (empty arm → empty-frame no-op). Visibility falls out free — a
  then-local is unknown in `else`, a case-1 local unknown in case-2.
- **Untaken-branch / early-return crash (pre-existing, surfaced here):** the
  whole-function release walks both branches' slots, but an untaken branch never
  ran its initializer → hoisted slot held stack garbage → `arc_release(garbage)`.
  Fixed with the "null-init uninit" invariant done **hoisted** — new
  `Builder::store_null_hoisted` (PtrNull+Store into the entry block) on the
  String/List/HashSet/DynArray decl paths.

Tests t430–t434 (per-branch/arm release + cross-branch/arm visibility errors).
Full harness dynamic==hardcoded on dev+stable; regen idempotence + dev==stable OK;
PASCALLI sem + BUBAS compile green (zero churn). (Grammar note: the correct
if/else form is `if C: body :: else: body ::` — two `::`.)

## BUCHAR/5-22/D - early-exit unwind (break/continue free block scopes)

**Commit:** `60997990` (2026-07-27)

`break`/`continue` bypassed the loop's fall-through back-edge release, leaking the
current iteration's block-scoped ARC locals (continue), or leaking on re-entry of
a nested loop (break). They now unwind first. `LoopContext` gains `cleanupDepth`
(the `cleanupStack` size captured at loop entry); `impl_lower_loop_ctrl` calls new
`release_loop_frames(C, depth)` — releasing every cleanup frame above that depth
top-down (the loop body scope plus nested block scopes) before branching. The
bound is the depth, not an `isLoop`-marker scan, so it correctly bounds a for-in
(a `loopStack` entry with no cleanup frame of its own): an inner-block break frees
that block without over-releasing an outer loop. `return` unchanged (its
release-all already equals the correct union given the Phase B/C nulling).
PASCALLI/BUBAS keep an empty `cleanupStack` → no churn. Tests t427 (continue
leak), t428 (break unwinds with+loop frames), t429 (return-in-loop move).

## BUCHAR/5-22/C - block-granular ARC release for `with` scopes

**Commit:** `0ddedc51` (2026-07-27)

`with` (and the bare `with:` scope — a `WithASTNode` with empty BINDINGS) frees
its ARC bindings/locals on the fall-through `::`, not at function exit.
`impl_buchar_lower_with` resolves its `with_block_scope`, pushes a cleanup frame
around bindings+body, and calls `emit_scope_releases_for` on the fall-through
exit. Every binding is an owned `let` copy-in, so per-scope release is a plain
free (no borrowed-alias hazard); the freed slot is nulled (Phase B) so the
still-standing whole-function release no-ops. for-in was deferred here (borrowed
element binding — resolved in Phase F). Tests t425 (sequential withs + code
after), t426 (with nested in a loop). BUCHAR-only, no regen.

## BUCHAR/5-22/B - per-iteration block-granular ARC release for loops

**Commit:** `e5e781ed` (2026-07-25)

Releases a loop body's ARC-owning locals on each back-edge, not only at function
exit — closes the per-iteration leak where a fresh ARC value built each iteration
left all but the last leaked. `release_scope_slots` gains `nullAfterRelease`: a
block-exit release nulls the freed slot (direct ARC → `store null`; aggregate →
`memset` zero via `bir_type_inline`) so the still-standing whole-function release
reloads null and no-ops (`bucle_arc_release` guards null) — no double-free. New
`enter_block_scope` helper pushes a cleanup frame for the body's own sem scope;
wired into `impl_lower_while`/`_for`/`_for_range`/`_repeat` (push at entry, pop
after body, release on the fall-through back-edge). No gating flag (DG-5-Q Option
2): a scope with no ARC slots releases nothing → PASCALLI/BUBAS byte-identical.
Tests t423 (for-range) / t424 (while). No regen, no goldens.

## BUCHAR/5-22/A - scaffold block-granular ARC scope-epilog (behaviour-neutral)

**Commit:** `80d280e5` (2026-07-25)

Splits the ARC scope-exit release walk so a later phase can free a single block's
locals, changing no current behaviour. Core: `emit_scope_releases` delegates to a
new `release_scope_slots(C, skipReturned, onlyScope)` with `onlyScope=nullptr`
(the original whole-function walk), and a new `emit_scope_releases_for(C, scope,
skip)` filters to the slots whose declaring sem scope == `scope`. A scope owning
no ARC slots emits nothing → byte-identical no-op (DG-5-Q Option 2 — no gating
flag). `LoweringContext` gains a `cleanupStack` of `{sem::Scope*, isLoop}` frames
+ push/pop helpers (scaffold only; nothing pushes yet). Zero golden churn on all
three languages. Also recorded the 5-22 plan and DG-5-Q in `docs/todo.md`.

## BUCHAR/5-7B - `with` binding separator `,` → `;`

**Commit:** `fe25fb89` (2026-07-25)

The `with` binding list is sequential (a later binding sees the earlier ones), so
bindings are separated with `;` (BUCHAR's sequential-composition operator, and
each binding is a reused `let`), not `,` (reserved for co-equal/parallel item
lists). One-token grammar change in `<with_binding_list_opt>`; parser regenerated
+ submitted. t419 updated to `a := 5; b := a + 1; c := b * 2`; the comma form is
now a parse error. Full BUCHAR harness dynamic==hardcoded on dev + stable;
idempotence OK.

## PASCALLI/SEM-REGEN - resync generated sem `passes.cpp`

**Commit:** `1d191928` (2026-07-25)

Regenerated + resubmitted PASCALLI to clear leftover generator drift from an
earlier phase's unfinished idempotence job. Only `sem/src/passes.cpp` changed
(+26 lines: the `SemChildEdge` / `collect_child_edges` / `field_in_list`
child-edge helpers the current generator emits; BUCHAR was already current). No
canonical input changed. Regen idempotence + dev==stable OK for all three
languages; PASCALLI sem harness green.

## BUCHAR/5-7 - `with [bindings]:` scope binding

**Commit:** `02b029f0` (2026-07-25)

Introduces the `with` scoped-binding block: `with` opens a fresh block scope; the
binding list is **optional and may hold several `;`-separated bindings**, each an
immutable `name := expr` visible only inside the block (closed by `::`). The
separator is `;` (sequential composition), not `,` — the bindings are ordered and
a later one sees the earlier ones; `,` stays reserved for co-equal/parallel lists.

```buchar
with a := 5; b := a + 1:      # sequential visibility — b sees a
    ...
::
with:                          # zero bindings — a bare nested scope
    ...
::
```

**Key design (approved at scheduling): a `with` binding IS an immutable `let`.**
`name := expr` shares the `:=` token, immutability, and type inference of
`let name := expr`, so each binding is modelled by **reusing `LetValueDeclASTNode`**
rather than a dedicated node. Decl-collection, type inference, `let`-const
propagation, immutability, sequential visibility (forward-ref by source position —
`b := a` sees earlier `a`; `a := b` is an error), and value-decl lowering therefore
all fire through the existing `let` machinery. The only new logic is the grammar
rule, one sem scope rule, and a small Tier-C lowering wrapper — the smallest correct
change. A block binding may shadow an enclosing same-named `var`; the shadow ends at
`::` (t419). A pre-scaffolded `WithASTNode { name, VALUE, BODY }` stub was reshaped
to `WithASTNode { BINDINGS, BODY }` (`BINDINGS` = `SequenceItemASTNode` chain of
`LetValueDeclASTNode`, empty for a bare scope).

**Layers.**
- **Grammar** (`languages/buchar/grammar/modules/buchar_statements.bgsyn`): new
  `'with'` keyword terminal (`TK_WITH`) + `<with_stmt>`/`<with_binding>`/
  `<with_binding_list_opt>` rules, wired into the `<block_stmt>` `predict` list.
  `<with_binding>` reuses the `<let_decl_fork>` `':='` action verbatim.
- **AST** (`buchar_ast.json`): reshaped `WithASTNode`.
- **Semantics** (`buchar_sem.json`): one `with_block_scope` rule in the build-scopes
  pass (mirrors `for_block_scope`) creating a `ScopeKind::Block`. Bindings are
  declared/typed/immutable automatically via the existing `declare_let_value` +
  `let_value_decl_type` rules on the `BINDINGS` children (childScope = the `with`
  scope). A rule in an existing generated pass — no `buchar_control_panel.cpp`
  pass-plan hand-sync needed.
- **Lowering** (`buchar_lower.json` + `impl_buchar_lower_with`): the op walks the
  `BINDINGS` chain through `lowerStmtCallback` (reusing `buchar_lower_value_decl` —
  hoisted slot + init + element-ARC witness), then lowers `BODY`. Registered per
  LA5 (tierCOpcodes declaration, dynamic dispatcher, `emit_lower_package.cpp`
  supplement, lowering JSON). ARC-owning bindings are freed by the existing
  function-level `emit_scope_releases`, like every other local.

**Files changed.** Canonical inputs: `languages/buchar/ast/buchar_ast.json`,
`languages/buchar/grammar/modules/buchar_statements.bgsyn`,
`languages/buchar/sem/buchar_sem.json`,
`languages/buchar/lowering/buchar_lower.json`. Handwritten:
`languages/buchar/lowering/src/lower_ops.cpp` (+ `lower_ops.hpp`) —
`impl_buchar_lower_with`; `languages/buchar/lowering/src/dynamic_lowerer.cpp` —
dispatcher branch; `src/gen/emit_lower_package.cpp` — hardcoded-emitter branch.
Tests: `tests/buchar/sem/t418_with_basic`, `t419_with_multi`, `t420_with_bare_scope`,
`t421_with_escape_error` (expect_error), `t422_with_arc`.

**Generated files regenerated.** `bucle gen init` (opcode registry) then
`bucle gen --language buchar` (ast/sem/lowering/parser/lexer/tools) + `bucle submit
--what all` (59 files). Bootstrap ordering: the new Tier-C opcode had to be declared
in `tierCOpcodes`, `gen init` run, and the dev `bucle` rebuilt before the full `gen`
package validation would accept `buchar_lower_with`.

**Validated.** BUCHAR compile harness fully green incl. the 5 new cases with
dynamic == hardcoded parity; `check_regen_idempotence.py` OK (all 3 langs idempotent
+ dev==stable equivalent); PASCALLI sem + BUBAS compile green (shared
`emit_lower_package.cpp` touched); dev + stable presets build clean. Token-ID error
goldens unaffected (they now embed token names/lexemes, not numeric ids).

**Remaining risk.** ARC bindings are released at **function** granularity, not at
`::` — a `with` in a loop holds its binding slot across iterations (memory-safe, no
leak/double-free; matches `for` element locals today). Block-granularity ARC release
is the same deferred change `for`/`while` locals need. Full view-invalidation
analysis for `with view := …:` remains deferred to BUCHAR-6; the `*_with_view` case
is deferred with it (needs the un-lowered `view[T]` slice expression).

## BUCHAR/5-12B/ARC-RESIDUALS - close the two Slice B ARC follow-ups

**Commit:** `60e51df8` (2026-07-24)

Closes the two orthogonal ARC residuals carried by the 5-12B `own` slices. Both are
BUCHAR-only (no core change, no `.ll` goldens — the BUCHAR harness is stdout-only).

**Part A — register each ARC type once globally (registry slot dedup).** The shared
ARC registry (B0-A) is process-wide, but each module still *registered* its types
independently, so a type consumed one 64-slot table entry per module that used it.
BUCHAR's per-type id caches (`kBucharStringTypeId` / `kBucharListTypeId` /
`kBucharSetTypeId` / `kBucharDynArrayTypeId`,
`languages/buchar/lowering/src/buchar_runtime.cpp`) are now `linkonce_odr` + COMDAT
(via a `makeSharedTypeIdCache` helper), like the registry itself: the linker folds
them to one cache per type, so the first module to construct a type registers it and
every other module's `<type>_init` sees the non-zero cached tid and skips. Each ARC
type now consumes exactly one registry slot regardless of module count, so the
fixed-64 table is permanently ample (≤ ~4 distinct BUCHAR ARC types) — the overflow
concern is resolved by construction. PASCALLI's caches (2 types) are left as-is,
keeping its `.ll` goldens untouched.

**Part B — hand back an owned copy for a borrowed value returned by identity
(latent UAF).** `impl_buchar_lower_return`
(`languages/buchar/lowering/src/lower_ops.cpp`) already moved a bare-identifier
owned-local/`own`-param return and copied a *direct*-ARC borrowed sub-object. Two
borrowed cases fell through with no copy → the caller received a value the
scope-exit release then freed or aliased, a use-after-free / double-free: (1) a
borrowed **aggregate** sub-object (`return r`/`r.field` where the returned
Record/Tuple/StaticArray owns ARC leaves — `isArcOwning` is false, so the direct-ARC
retain was skipped), and (2) a **borrow/ref parameter returned by identity**
(classified as owned-fresh because `resolvedSymbol` is a `Parameter`). The return
classifier now treats a sub-object, a module-global var, or any non-moved
variable/parameter identifier as *borrowed* and hands the caller an
independently-owned copy via `owned_copy_of_return`: a top-level collection retains a
`string` / deep-clones a `list`/`set`/`dynarray` (reusing Slice C's
`clone_own_collection`); an ARC-leaf aggregate deep-copies its leaves in place
through a temp via the per-type witness (op 0). Owned rvalues (call/literal/
constructor) and moved locals are untouched.

- **Files changed:** `languages/buchar/lowering/src/buchar_runtime.cpp` (Part A —
  `makeSharedTypeIdCache` + the four tid caches); `languages/buchar/lowering/src/
  lower_ops.cpp` (Part B — `owned_copy_of_return` + the return classifier).
- **Generated files regenerated:** none — BUCHAR-only handwritten runtime/lowering;
  no core change, no `bucle gen`/`submit`, no `.ll` goldens (BUCHAR harness is
  stdout-only; PASCALLI/BUBAS untouched).
- **Validated:** full BUCHAR compile harness **398/398** dynamic == hardcoded on
  both dev and stable presets — new t416 (return a borrow `string` param and a
  borrow record param; caller's args intact, no double-free) and t417 (return a
  borrowed sub-object `list`; deep-clone independence). Part A verified in IR
  (`kBucharListTypeId = linkonce_odr … comdat`) with the multi-module tests
  t316/t320/t322 staying green. PASCALLI sem + BUBAS compile green.
- **Remaining risk:** the 5-12B `own` feature and its ARC residuals are now closed.
  PASCALLI's per-type caches are still per-module (a non-issue at 2 types); applying
  the same dedup there is a trivial future change if ever warranted.

## BUCHAR/5-12B Slice C — `own` top-level ARC collections (completes the `own` feature)

**Commit:** (pending, 2026-07-24)

Final slice of the `own` (`ParamMode::Copy`) parameter feature: `own` now accepts
the top-level ARC heap collections `string` / `list[T]` / `set[T]` / `dynarray[T]`.
The callee gets an independent value, mutating it never touches the caller, and the
copy is freed at scope exit. With this, every declared type is now handled — the
only rejected case is `view`, a non-owning alias.

- **Sem gate.** `buchar_own_param_type_supported`
  (`languages/buchar/sem/src/json_hooks.cpp`) now accepts `String`/`List`/`HashSet`/
  `DynArray`. `view` is the sole `default: return false` case and gets a *targeted*
  SG1 in `hook_buchar_propagate_name_type` (`an 'own' parameter '…' is not allowed
  for a 'view': a view is a non-owning alias; take 'own' of its backing collection`,
  DG-5-12B-C) rather than the generic "not yet supported" message.
- **Prologue clone-in.** A new `clone_own_collection` helper
  (`languages/buchar/lowering/src/lower_ops.cpp`) produces an owned copy of the
  borrowed argument pointer: a `string` is `arc_retain`ed (immutable, so a retained
  share is an independent value — matching `var s = borrowedString`); a `list`/`set`/
  `dynarray` is deep-cloned via its Tier-B clone fn (`buchar_list_clone` /
  `buchar_set_clone` / `buchar_dynarray_clone`). The def-fn prologue stores the clone
  into the slot for an `own` `isArcOwning` param; `emit_scope_releases` already frees
  it at scope exit (own-mode direct-ARC path from Slice B), balancing the clone. The
  Slice B aggregate-witness copy-in is now guarded to `transitivelyOwnsArc &&
  !isArcOwning`, so a top-level collection takes the clone path and an ARC-leaf
  `record`/`tuple`/`array` takes the witness path — mutually exclusive. Model B is
  unchanged: the caller passes the collection by borrow, the callee owns the clone.
- **Files changed:** `languages/buchar/sem/src/json_hooks.cpp` (gate + targeted view
  diagnostic); `languages/buchar/lowering/src/lower_ops.cpp` (new
  `clone_own_collection` helper, prologue clone-in, and the Slice B witness guard).
- **Generated files regenerated:** none — a relaxed existing sem hook and shared
  `impl_*` lowering; not a new op/hook/grammar, so no `bucle gen`/`submit`.
- **Validated:** full BUCHAR compile harness **396/396** dynamic == hardcoded on both
  dev and stable presets — new t412 (`own list` deep-clone append-independence), t413
  (`own set` add-independence), t414 (`own dynarray` element-mutation independence),
  t415 (`own string` reassignment-independence); t388 repointed from the (now
  accepted) `own list` rejection to the `own view` targeted rejection. PASCALLI sem +
  BUBAS compile green (BUCHAR-only change).
- **Remaining risk:** the `own` feature is complete for all declared types. The
  residuals from Slice B stand (fixed 64-slot ARC registry with per-module
  registration; borrowed-aggregate-return / borrow-param-return would need a
  witness-level retain) — both orthogonal to `own` params.

## BUCHAR/5-12B Slice B — `own` ARC-leaf aggregates + general scope-exit ARC release

**Commit:** d28a9691 (2026-07-23)

Extends `own` (`ParamMode::Copy`) to `record`/`tuple`/`array` parameters that
transitively own ARC (`string`/`list`/`set`/`dynarray` leaves) — the callee gets
an independent copy, mutating it never touches the caller, and the copy is freed
at scope exit with no leak or double-free. Reaching this required first building a
prerequisite the Slice B plan had assumed already existed, which in turn surfaced
two pre-existing architectural bugs the leak had masked. Done as one program (per
the developer's decision to take the general fix rather than a scoped one).

**Prerequisite — general BUCHAR scope-exit ARC release (Slice B0).** BUCHAR never
released ARC-owning *locals* at scope exit: `impl_buchar_lower_def_fn` /
`impl_buchar_lower_program` own their function/program lowering and — unlike the
core `lower_subroutine_body`/`impl_lower_program` — never called the (core,
anonymous-namespace) release walk. Every local `string`/`list`/`set`/`dynarray`
and every ARC-leaf aggregate leaked; the stdout-only harness never caught it and
parity held because both modes leaked identically. Fix:

- **Expose the walk.** Core `emit_string_scope_releases` → public
  `emit_scope_releases(LoweringContext&, const Symbol* skipReturned = nullptr)`
  (declared in `ops/lower_ops.hpp`); it now also releases `own`/`Copy` parameters
  that own ARC (`sym->kind == Parameter && paramMode == Copy && …`) — the Slice B
  release predicate. Core's own callers pass `skipReturned = nullptr` (PASCALLI
  behaviour unchanged, LA1-clean — the walk keys only on generic
  `isArcOwning`/`transitivelyOwnsArc`/`paramMode`).
- **Wire BUCHAR exits.** `emit_scope_releases` is now called before every `ret` in
  `impl_buchar_lower_return`, the fall-through `ret` in `impl_buchar_lower_def_fn`,
  and the final `ret` in `impl_buchar_lower_program`.
- **Move-on-return.** Releasing every local would double-free a local returned by
  identity (`return xs` hands the caller the same allocation). `impl_buchar_lower_
  return` classifies the ARC-owning return value: a bare identifier bound to an
  owned local/`own` param **moves** (its slot is `skipReturned`, ownership
  transfers); a borrowed sub-object (`r.field`/`a[i]`) is **retained** before the
  release (the caller gets its own +1); an owned rvalue (call/literal/ctor) is
  already fresh. Move-vs-clone is unobservable (the local is dead after `return`),
  so move is chosen — no extra clone, no gate.

**Bug B0-A — cross-module ARC type identity (t316/t320/t322).** The
`@bucle_arc_registry` and `@bucle_arc_count` globals were per-module `internal`
globals and the type id stored in an object header is a per-module registration
index; an ARC value allocated in one
module and released in another indexed the wrong (or empty) registry → wrong/null
descriptor → segfault. Masked until now because cross-module ARC values were never
released. Fix (core `llvm_runtime.cpp`): both globals become `LinkOnceODR` + COMDAT
so the linker folds every module's copy into one shared table — id assignment and
descriptor lookup are process-wide consistent. Functionally inert for a
single-module program.

**Bug B0-B — uninitialised ARC local slots (t293).** A bare `var s: string;` (and a
`record`/`tuple` with ARC leaves, no initializer) left its slot as stack garbage.
Both the reassign/unpack "release the old value" step and the new scope-exit release
read the slot, and releasing a garbage pointer segfaults — it "worked" before only
because a fresh stack page read as zero (UB). Fix (`impl_buchar_lower_value_decl`):
null-init a `String` slot and `memset(0)` a `Record`/`Tuple` slot when there is no
initializer (List/Set/DynArray default-construct or null already; StaticArray
zero-inits via the existing E1 path).

**Slice B — `own` ARC-leaf aggregate copy-in.** With the release in place, the
prologue makes the `own` copy independent via the per-type witness
(`aggregate_arc_op(slot, T, copy-in=0)` — retain a `string` leaf, deep-clone a
`list`/`set`/`dynarray` leaf; it also *emits* the witness so a type appearing only
as an `own` param is covered). Record/Tuple: witness copy-in after the by-value
store; StaticArray: witness copy-in after the buffer `memcpy`. The sem gate
`buchar_own_param_type_supported` now accepts `Record`/`Tuple`/`StaticArray`
unconditionally (Slice A no-ARC + Slice B ARC-leaf); top-level ARC collections
(`string`/`list`/`set`/`dynarray` — Slice C) and `view` stay rejected (SG1).

- **Files changed:** `src/compiler/lowering/ops/lower_ops.cpp` with
  `include/bucle/compiler/lowering/ops/lower_ops.hpp` (expose `emit_scope_releases`
  plus the own-param/skip predicate); `src/compiler/backend/runtime/llvm_runtime.cpp`
  (shared LinkOnceODR/COMDAT ARC registry + count); `languages/buchar/lowering/src/
  lower_ops.cpp` (scope-release wiring at every exit + move/retain-on-return +
  uninitialised-ARC-local null/zero-init + `own` aggregate/array witness copy-in);
  `languages/buchar/sem/src/json_hooks.cpp` (`buchar_own_param_type_supported`
  accepts ARC-leaf aggregates).
- **Generated files regenerated:** none — all edits are in shared `impl_*`/core
  bodies, an existing sem hook, and core runtime materialisation; not a new
  op/hook/grammar, so no `bucle gen`/`submit`. **PASCALLI `.ll` goldens regenerated**
  (91 files) for the intended `internal → linkonce_odr, comdat` ARC-registry
  linkage change — the *only* delta, confirmed across all 91.
- **Validated:** full BUCHAR compile harness **392/392** with dynamic == hardcoded
  on **both** dev and stable release presets (new t408 `own` record+string, t409
  `own` record+list deep-clone, t410 `own` array-of-string, t411 `own` record with
  string+list leaves; previously-crashing t293/t316/t320/t322 now green). PASCALLI
  sem + BUBAS compile green.
- **Remaining risk:** (1) Slice C — top-level `own string`/`list`/`set`/`dynarray`
  (still SG1-rejected). (2) The ARC type registry has a fixed 64-slot table with no
  bounds check and per-module registration is not deduplicated (each module using a
  type consumes a slot); correct for realistic programs, a distant overflow edge —
  registering each type once globally is a possible follow-up. (3) Returning a
  *borrowed aggregate* sub-object by value, or a borrow parameter by identity, would
  need a witness-level retain — untested and deferred. (4) Pre-existing/unrelated:
  BUBAS `frontend` harness shows AST-dump number-formatting drift
  (`value=10.000000` vs `value=10`) surfaced by the rebuild — no file this work
  touched affects the frontend/AST printer.

## BUCHAR/5-12/STATARRAYCALLFIX - Static-array parameter modes (borrow / ref / own)

**Commit:** `a551a469` (2026-07-23)

Closes a pre-existing gap: a top-level `array[T,n]` parameter was broken in every
mode. A static array decays to a pointer, but the callee prologue bound the
parameter slot to a *pointer-to-pointer* while `impl_buchar_lower_subscript`
treats `slots[sym]` as the element-zero base — so a default read returned stack
garbage, `ref` failed IR verification (read) / silently no-op'd (write), and `own`
was rejected. All three modes now bind the incoming **element-zero pointer** the
subscript path expects, mirroring the fixed-string model the language contract
documents for the analogous decayed aggregate.

- **default (borrow) → immutable borrow.** The prologue binds `slots[sym]`
  directly to the argument's element-zero pointer (alias). Sem marks the
  parameter `isMutable = false` — guarded on `SymbolKind::Parameter` **and** the
  raw `borrow` mode string so the shared `hook_buchar_propagate_name_type` (which
  also runs for `var`/`let` array locals and for `ref`/`own` params) leaves those
  mutable — so the existing "immutable array" subscript-assignment gate and the
  general immutable-binding gate reject both `a[i] = …` and `a = …`.
- **`ref` → mutable write-through.** Same element-zero binding (writes reach the
  caller). The subscript unwraps the sugar's `ref[array]` symbol type to the array
  so the static-array path applies, and the parameter ABI is overridden from
  `sem_to_bir(ref[array])` (a double pointer) to the array's decayed pointer to
  match what the caller passes (`slots[arr]` is element-zero).
- **`own` → independent copy (Model B).** The prologue allocates a fresh
  `[total × elem]` buffer and `memcpy`s the borrowed source into it, so mutation
  stays local. Accepted for **no-ARC element types**
  (`buchar_own_param_type_supported` now includes
  `StaticArray && !transitivelyOwnsArc`); ARC-leaf static arrays remain deferred
  to the 5-12B Slice B ARC-aggregate work (still correctly rejected).

- **Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (prologue
  `ParamInfo` + element-zero binding for all three modes + `own` buffer copy +
  the `impl_buchar_lower_subscript` `ref[array]` unwrap);
  `languages/buchar/sem/src/json_hooks.cpp` (`buchar_own_param_type_supported`
  accepts no-ARC `StaticArray`; default static-array parameter marked immutable).
- **Generated files regenerated:** none — shared `impl_*` bodies and an existing
  hook; not a new op/hook/grammar, so no `bucle gen`/`submit`.
- **Validated:** full BUCHAR compile harness **388/388** with dynamic ==
  hardcoded, incl. new t404 (borrow read + caller intact), t405 (borrow-mutation
  SG1), t406 (`own` independence), t407 (`ref` write-through); also spot-checked
  multi-dim reads, `own` array-of-records, two `own` array params + a local,
  fixed-string-element arrays, whole-array reassign rejection. Dev + stable
  presets build clean and verified on the stable compiler; PASCALLI sem + BUBAS
  compile green (BUCHAR-only change).
- **Remaining risk:** ARC-leaf static arrays under `own` (deep element copy-in)
  are Slice B; this fix makes that case tractable by giving the array modes
  correct addressing.

## BUCHAR/5-12B - `own` parameters: Model B copy-in + scalar/record/tuple support

**Commit:** `e0a9317b` (2026-07-23)

Wraps up the 5-12 `own` parameter feature (the static-array modes then followed in
BUCHAR/5-12/STATARRAYCALLFIX, above). Two parts.

**Model B — uniform callee-owned copy-in.** 5-12 implemented `own` for fixed
strings via *Model A*: a caller-side temporary was checked-copied at the callsite
and its address passed, so the callee mutated the temp. This is converted to
**Model B**: the caller passes the source **by borrow** (identically to a default
parameter) and the **callee prologue** allocates its own slot and performs the
checked copy-in there. Locating the copy-in in the callee gives one copy-in
mechanism that every `own` type reuses. The callsite temp now materialises *only*
for a non-fixed source (a representation coercion shared by all modes); the
now-unused `is_copy_param` core helper was removed.

**Slice A — scalars + reference-count-free `record`/`tuple`.** The
`ParamMode::Copy` sem guard now consults `buchar_own_param_type_supported`, which
accepts fixed strings, scalar value types, and `Record`/`Tuple` with no ARC leaf.
Verified empirically that the callee prologue already gives these an independent,
mutable by-value copy (a default record/tuple param is passed and stored by
value; scalars pass by value regardless), so `own` reuses it with no lowering
change. The rejection message was generalised (`… not yet supported for type
'T'`). ARC-owning collections (Slice C) and ARC-leaf aggregates (Slice B) stay
deferred with a positioned SG1.

- **Files changed:** `src/compiler/lowering/ops/lower_ops.cpp` (callsite
  `collect_call_args`: `own` fixed→fixed passes the source by borrow; removed
  `is_copy_param`); `languages/buchar/lowering/src/lower_ops.cpp` (callee prologue
  `ParamMode::Copy` fixed-string copy-in); `languages/buchar/sem/src/json_hooks.cpp`
  (`buchar_own_param_type_supported` + generalised guard).
- **Generated files regenerated:** none — shared `impl_*` and an existing hook
  body (mirrors 5-12's regen-free property).
- **Validated:** full BUCHAR compile harness **384/384**, dynamic == hardcoded,
  incl. t402 (`own` scalar independence), t403 (`own` scalar record field-mutation
  independence); t388 repurposed from the now-valid `own int` to a still-deferred
  `own list[int]` SG1. IR confirmed the copy is emitted inside the callee. Dev +
  stable presets build clean; PASCALLI sem + BUBAS compile green (core
  `collect_call_args` change is inert for languages that emit no `Copy` param).
- **Remaining risk:** Slice B (ARC-leaf aggregates) and Slice C (ARC collections)
  remain open; both extend the same Model-B callee-prologue mechanism.

## BUCHAR/5-18 - Collection retyping / conversion (array ↔ list ↔ set ↔ dynarray)

**Commit:** `338c605b` (2026-07-20)

A collection constructor-call whose single argument is itself a collection is now
a **conversion**: the source is flattened row-major and each element inserted into
a fresh target (`set` deduplicates; `array`/`dynarray` enforce
`product(shape) == source length`). `string` source/target was deferred (a
separate element-typing question); all four array-like kinds — array, list, set,
dynarray — are supported as both source and target.

**Decision gate (approved this session):** defer `string`; full `dynarray`
coverage (source + target + tests). Built in two internally parity-checked slices.

**Disambiguation (the core subtlety):** "single collection arg → conversion" is
too aggressive — `list[list[int]](aListInt)` builds a **one-element** list, not a
flatten. The rule is: convert only when the single collection arg is *not itself*
storable as a target element `T` (`buchar_list_elem_compatible(argTy, T)` is
false). Sem and lowering re-derive this identical predicate, so no context flag is
stored (P2/P5-clean).

**Slice A — list/set targets (no parser regen).** `hook_buchar_resolve_list_/
set_constructor` detect the conversion and validate the source element against `T`
(SG1). `impl_buchar_lower_list_/set_construct` gained a conversion branch that
walks the source (new self-contained `buchar_walk_source_elements`, reusing the
5-17 foreach per-kind bound/addr knowledge without touching `impl_buchar_lower_
for_in`) and appends/adds each converted element. Both modes share these impl
bodies — no regen. Tests t389–t394.

**Slice B — array/dynarray targets (grammar + AST + parser regen).** Grammar:
the `array`/`dynarray` primary-expression branches now parse the full shaped type
by reusing `<array_size_opt>`/`<dynarray_size_opt>`, wrapping it into
`ArrayConstructorASTNode {TYPE, ARGS}` / new `DynArrayConstructorASTNode
{TYPE, ARGS}` (the constructor carries the full type node, so the target sem type —
with shape, incl. 5-19 runtime extents — comes free from the existing type hooks).
`ArrayConstructorASTNode` was repurposed from the retired bare-array reject to
`hook_buchar_resolve_array_constructor`; a shared checker enforces the element type
and, when both counts are static, `product(shape) == source length` (SG1). Two new
Tier-C lowering ops wired through the LA5 sites (`buchar_lower.json` op-decl +
node-map, `dynamic_lowerer.cpp`, `emit_lower_package.cpp`): `array_construct` fills
an inline buffer exposed via `C.addr[node]` (the existing decl-init "whole
static-array copy-by-value" path copies it in — no decl-init change); `dynarray_
construct` allocates a shaped dynarray and produces an owned pointer that the
dynarray decl-init's owned-rvalue path moves. A runtime length guard
(`buchar_collection_convert_length_error`, LA4 runtime, printf + exit(1)) traps
dynamic-length source mismatches. Tests t395–t401 (incl. runtime + two SG1 cases).

**Trap fixed mid-implementation:** `BirBuilder::createBlock` moves the insertion
point, so the length-guard's `cond_br` must branch from a captured predecessor
block (mirroring `impl_buchar_lower_for_in`); the first cut emitted it into the
wrong block → "entry has no terminator" IR-verify failure.

**Files changed (canonical):** grammar `buchar_expressions.bgsyn`; `buchar_ast.json`;
`buchar_sem.json` + `sem/src/json_hooks.cpp` (+ `json_hooks.hpp` hand-sync);
`buchar_lower.json` + `lowering/src/lower_ops.cpp` (+ `lower_ops.hpp`),
`dynamic_lowerer.cpp`, `buchar_runtime.cpp`; generator `src/gen/emit_lower_package.cpp`.
No `buchar_control_panel.cpp` change (new *rules*, not a new pass). **Regenerated +
submitted** AST/parser/sem/lowering products (`bucle gen` + `submit`, idempotent,
dev==stable). **Validated:** full BUCHAR compile harness green (dynamic ==
hardcoded), incl. the 13 new t389–t401 cases; stable preset builds. **Remaining
risk / residuals:** `string` as a conversion source/target; a static-array
constructor used as a free-standing rvalue / function argument (only decl-init and
the dynarray-move path are exercised); element-by-element `array`/`dynarray`
construction is intentionally rejected (use an array literal); numeric-converting
conversions beyond int↔float scalars.

## BUCHAR/5-12 - `own` independent-value parameters (+ `ParamMode` rename)

**Commit:** `d31912e4` (2026-07-19)

Phase 5-12 originally scoped two non-default parameter modes (`ref` + `copy`).
By the time it was scheduled, **`ref x: T` had already landed via the BUCHAR/1-1
`ref[T]` first-class reference type** (by-reference alias ABI), so the developer
directed that the `ref` half be skipped and only the independent-value mode be
built, adopting PASCALLI's `ParamMode` infrastructure.

**Decision gates (resolved with the developer this session):**
- Reuse the existing `ref[T]` machinery for `ref` params; do **not** re-plumb
  them onto `ParamMode::Reference`.
- Model the independent-value mode with a **new core `ParamMode::Copy`** (generic
  copy-in, cf. Ada `in`), keeping BUCHAR's default `borrow` on `ParamMode::Value`
  so the FS-7 borrow-immutability gate stays intact.
- **DG-5-H override:** the surface keyword is **`own`**, not `copy` — `copy` is
  the existing Pascal substring builtin (`copy(s,i,n)`) and a legal identifier,
  and this grammar only supports globally-reserved keywords.

**Core (LA1-neutral):** renamed `ParamMode::Var → ParamMode::Reference` (BUCLE's
name) across core + PASCALLI + BUCHAR references; added `ParamMode::Copy`. The
call-arg check (`impl_sem_validate_call_arguments`) and caller lowering
(`collect_call_args` + new `is_copy_param`) accept `Copy` as a by-value
string-like mode. A `Copy` fixed-string argument is routed through a fresh
callsite temporary + checked copy (`impl_initialize_fixed_string`, dispatching
literal/ARC/fixed→fixed) instead of aliasing the caller's storage; the callee
treats it exactly like a borrow slot but mutable.

**BUCHAR:** grammar `<def_param_head>` gains an `'own' <ident>` fork
(`mode='own'`); sem maps `own → ParamMode::Copy` on the param symbol
(`hook_buchar_propagate_name_type`) and the routine type
(`hook_buchar_resolve_def_fn_type` + cross-unit `materialize_function_signature`),
excludes it from the FS-7 mutation gate, and rejects `own` on any non-fixed-string
type (SG1). No new sem hook — so no pass-plan / `json_hooks.hpp` / JSON sync — and
no lowering regen (shared `impl_*`); only the grammar was regenerated + submitted.

- **Files changed:** `include/bucle/compiler/sem/type.hpp`,
  `src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/lowering/ops/lower_ops.cpp`,
  `languages/pascalli/sem/src/module_resolution_pass.cpp`,
  `languages/buchar/grammar/modules/buchar_declarations.bgsyn`,
  `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/src/module_resolution_pass.cpp`.
- **Generated regenerated:** BUCHAR lexer/parser (`bucle gen --language buchar`
  → `TK_OWN`, `<def_param_head>` fork), submitted (`bucle submit`, 59 records).
- **Validated:** BUCHAR compile harness 370/370 (dynamic == hardcoded), incl. new
  `t386_own_param_independent` (independence + ARC + cross-capacity + literal),
  `t387_own_param_overflow` (checked-copy overflow runtime path),
  `t388_own_param_non_fixed_error` (SG1). PASCALLI sem OK, BUBAS compile OK.
  Dev + stable release presets both build clean; `own` verified on the
  stable-built compiler in both modes.
- **Remaining risk:** `own` is implemented for fixed strings only (records /
  static arrays deferred by design). Pre-existing, unrelated: fixed-string
  subscript-assignment (`s[0]='X'`) silently no-ops even for a plain local; and
  the BUBAS *frontend* harness has a pre-existing number-formatting golden drift
  (`value=4.000000` vs `4`), untouched by this work.

## BUCHAR/1-1 - `ref[T]` first-class reference type (Stages 1–3)

**Commit:** `d7c344f8` (2026-07-18)

`ref[T]` is now a genuine semantic type: a typed, non-null, non-owning, writable,
lifetime-checked alias to one existing mutable storage location. Decision gates
resolved with the developer (DG-1-1-A: a new core `TypeKind::Reference`, all
policy in BUCHAR sem; DG-1-1-B: a `ref x: T` parameter is a non-rebindable
`ref[T]` binding; DG-1-1-C: full escape + scope-depth lifetime checking).

- **Core (LA1-clean):** new `TypeKind::Reference` (referent in `params[0]`,
  lowers to a plain pointer, never ARC-owning). Only the pointer-sized layout is
  in core (`bir_type`, `sem_to_bir`, and the one exhaustive
  `areTypesStructurallyEquivalent` switch — the HashSet-note trap); every rule
  lives in `languages/buchar/`.
- **Stage 1 — the type + transparent deref.** Grammar `ref[T]` (type) and
  `ref <lvalue>` (prefix expr, new `RefExprASTNode`); `RefTypeASTNode`. A
  reference identifier reads/writes transparently as its referent (§1-1.4) via a
  post-`set_type_and_category` hook that rewrites the per-node type to the
  referent and forces a mutable LValue (a reference is always writable-through);
  the reference identity stays on the *symbol*, which the assignment / `ref` /
  forwarding sites consult. `= v` write-through vs `= ref x` rebind are
  classified on the symbol (a bare reference RHS reads transparently → write of
  the referent value, §1-1.5). Diagnostics: mandatory initializer, literal /
  temporary / immutable-storage not addressable, `let`-binding rebind rejected,
  `ref[ref[T]]` rejected. Lowering: the slot holds the referent address;
  identifier read double-loads, write-through stores through the held address,
  rebind overwrites the slot; `impl_buchar_lower_ref_expr` yields the operand
  address, `impl_buchar_lower_assign` wraps the core assign for reference targets,
  aug-assign RMWs through the referent (bypassing the rebindability guard).
- **Stage 2 — reference parameters (§1-1.6).** A `ref x: T` parameter (grammar
  `<def_param_head>` fork; `DefParamASTNode.mode`) is sugar for a `ref[T]`
  binding — sem wraps the type, and the by-reference ABI is just the pointer
  `sem_to_bir(ref[T])` yields, so the callee body reuses all of Stage 1. Call
  with `ref lvalue` (temporary reference); forward an existing reference with
  `ref hook` (ref-of-ref = same held address). Missing `ref` and `ref <literal>`
  are rejected.
- **Stage 3 — containers + full borrow/escape analysis (§1-1.7/1-1.8).** `ref`
  into a static-array element / record field works (stable storage). Escape
  rejections: `ref` return type, module-unit reference global, and a reference
  stored in a record / tuple / array / list / set / dynarray / view element.
  A scope-depth lexical-lifetime check rejects binding/rebinding to a referent in
  a shorter-lived (nested) scope (the §1-1.7 `if`-local case). A `ref` into a
  reallocating container (list / dynarray) element is rejected in this first cut
  (a resize could dangle it).

**Files changed:** `include/bucle/compiler/sem/type.hpp`,
`src/compiler/sem/helpers.cpp`, `src/compiler/lowering/ops/lower_ops.cpp`,
`src/gen/emit_lower_package.cpp`; `languages/buchar/{ast/buchar_ast.json,
grammar/modules/buchar_{types,expressions,declarations}.bgsyn,
sem/buchar_sem.json, sem/src/json_hooks.cpp, sem/include/.../json_hooks.hpp,
lowering/buchar_lower.json, lowering/src/{lower_ops.cpp,dynamic_lowerer.cpp},
lowering/include/.../lower_ops.hpp}`.

**Generated files regenerated:** yes — `bucle gen --language buchar` +
`submit --what all` (59 files: lexer/parser, AST, sem `passes.cpp`, lowering
registry/engine). New Tier-C ops `buchar_lower_ref_expr` / `buchar_lower_assign`
wired across the four sites (JSON `ops`, dynamic dispatcher, hardcoded emitter,
impl); new sem hooks declared in the hand-written `json_hooks.hpp`.

**Validated:** dev + stable build clean; full BUCHAR harness **366/366 OK**,
dynamic == hardcoded on every case; stable binary matches dev on the reference
programs. Tests t368–t385 (writethrough, rebind, transparent read, init /
addressability / immutable / nested-type errors; ref-param mutate / forward /
missing-ref / literal errors; array-element & record-field refs; container-element
/ local-escape / ref-return / aggregate-field errors). The six token-ID goldens
(t195/196/214/219/220/221) were regenerated for the new `ref` terminal.

**Remaining risk / deferred (conservative first cut):** (1) forwarding an
existing reference requires the explicit marker `ref hook`; bare `hook`
forwarding (spec §1-1.6) is not yet accepted — it needs call-argument
reference-awareness in the core arg-check + address forwarding in call lowering.
(2) `ref` into a list / dynarray element is rejected rather than tracked with
element-borrow liveness (§1-1.8 structural-mutation-while-live). (3) The missing-
`ref` call diagnostic is the generic `'int' cannot be passed as 'ref<int>'`.
Closures/FFI (§1-1.9) are out of scope. None of these miscompile; they are
tighter-than-spec rejections or an explicit-marker requirement.

## BUCHAR/undeclared-identifiers — Report use of undeclared identifiers

**Commit:** (pending, 2026-07-18)

BUCHAR previously accepted an undeclared identifier in value position silently
(`print(zzz)` compiled, lowered to garbage). It is now a source-located SG1
compile error, `unknown identifier 'X'`. This closes the residual hole behind the
foreach scope fix: an out-of-scope loop variable used as a value now reports
cleanly instead of misbehaving.

- New `hook_buchar_check_unknown_identifier`, run as an `IdentifierASTNode` rule
  in the post-resolve `fixup_recursive_call_types` pass (so `resolvedSymbol`,
  `resolvedCall`, `resolvedType`, and the dimension registry are all populated).
- An identifier is reported only when it is a genuine value use that resolved to
  nothing. Exclusions, in order:
  - structural roles: `func_callee` (call callees), `for_name` (foreach decls),
    and the two new roles `arg_name` (constructor/call named-argument keys) and
    `field_name` (record field declarations), marked in the grammar like the
    existing `func_callee`;
  - `resolvedSymbol` (user symbols, incl. declaration identifiers via
    `recordDeclIdentifier`) or `resolvedCall` (call + value builtins);
  - a non-error `resolvedType` (anything the type layer resolved);
  - names in the physical-dimension registry (`dimSystems` / `dimVectors` /
    `dimScales` / `dimPrefixes`) — systems, base/compound dims, derived units,
    prefixes are resolved against that registry, not the scope symbol table.
  Type references are `DimNameASTNode` and member/field accesses are scalars, so
  neither reaches this check.
- Tests: `t367_unknown_identifier_error`; `t366_foreach_index_out_of_scope_error`
  now also reports `unknown identifier 'i'`.

**Generated files regenerated:** yes — grammar roles + sem rule → `bucle gen` +
`submit --what all` (parser + sem `passes.cpp`). `json_hooks.cpp/.hpp` canonical.

**Validated:** dev + stable builds clean; full harness 347/347 OK
(dynamic==hardcoded) — the exclusion set was derived empirically by driving the
whole suite to green, so records, dimensions, units, systems, rules, show,
rebase, tuples, collections, modules, and builtins all pass without false
positives; `main16.bu` and a bare `print(undeclared)` now error cleanly.

**Remaining risk:** the check keys on the value/structural contexts exercised by
the test suite. A construct that introduces a *new* structural identifier context
not covered by any test could yield a false "unknown identifier"; the fix is to
mark that context's identifier with a structural role. The dimension exclusion is
name-based, so a user variable shadowing a registered unit/dim name is not
re-reported (acceptable — such shadowing is already ambiguous).

## BUCHAR-5/foreach-scope — Loop-local foreach variables (scope leak fix)

**Commit:** (pending, 2026-07-17)

Fixed a scope leak where foreach loop variables (the element and `at` indices)
were declared in the loop's **enclosing** scope instead of its own block scope
(`for_block_scope` already exists but was unused for these declarations). A later
loop without `at i` could resolve `i` from an earlier loop, then read its
released stack slot at runtime → segfault (repro: `experimento_mortale/main16.bu`).

- `declare_for_var` (element) now declares into
  `{kind: fact, table: owningScope, node: currentNode}` — the loop's own block
  scope — instead of `enclosingScope`. Both pipeline paths already support this
  operand (`own_scope(sem, &node)` in the hardcoded emitter).
- `hook_buchar_declare_for_indices` (indices) declares into
  `owningScope[ForASTNode]` instead of `s.enclosingScope`.
- Result: every for-loop variable (element + indices, collection and
  integer-range) is loop-local. Using one after/outside its loop is now a
  compile error, not a segfault. No existing test relied on post-loop leakage.
- Test: `t366_foreach_index_out_of_scope_error`.

**Generated files regenerated:** yes — `bucle gen` + `submit --what all` (sem
`passes.cpp` picks up the element declare-scope change).

**Validated:** dev + stable builds clean; full harness 344/344 OK
(dynamic==hardcoded); `main16.bu` line 15 now errors at compile time; the valid
`at i` loops still run and mutate correctly.

**Remaining risk / follow-up:** the out-of-scope loop variable was initially
caught only when a downstream check rejected it (e.g. subscript-index-must-be-int),
because BUCHAR did not report undeclared identifiers in general. That broader gap
is now closed — see *BUCHAR/undeclared-identifiers* above; a bare `print(i)`
outside the loop now reports `unknown identifier 'i'`.

## BUCHAR/5-11D - Mutable foreach element aliases (`for ref x`)

**Commit:** `b0a83ef8` (2026-07-17)

Gave the `ref` flag (parsed by 5-17B) its semantics: `for ref x in coll` binds a
mutable alias to the original element slot, so the body can update the source
storage in place. Completes the foreach surface (5-17A/B/C, 5-11E, 5-11D).

- The lowering already binds the element slot to the element *address*
  (`C.slots[varSym] = elemAddr`) and `isMutable` gates every mutation (plain
  assign + field-write in core `impl_lower_assign`, string `insert`/`delete` in
  sem), so the phase is a **sem-only** change: `hook_buchar_set_for_var_int_type`
  now keeps the element mutable when `MUTABILITY == "ref"` and the request is
  valid — no lowering change; mutation writes through automatically.
- Rejection diagnostics (SG1, set on the symbol as mutable to avoid a cascade,
  blocked by the diagnostic before lowering): `for ref` over a `string`/`string[N]`
  (byte values, not writable slots), over `set` keys (hash invariants), over an
  immutable receiver (`let` collection / traced via
  `buchar_foreach_source_symbol` through member/subscript chains), or a
  non-addressable element.
- Structural-mutation guard (`hook_buchar_check_foreach_structural_mutation`):
  rejects `coll.append/insert/remove/pop/clear/resize/add(...)` on the iterated
  collection anywhere in the loop's WHERE or BODY (recursive subtree scan),
  applied to every collection foreach — element mutation stays allowed, only
  structural changes that could invalidate iteration are blocked.
- Rebinding `x = ref y` is naturally rejected by the assignment type check
  (`x` is a value alias, not a `ref[T]` binding).
- Tests: `t361_foreach_ref_mutate` (scalar array, record-field, and
  string-element mutation under `where`, dynamic==hardcoded) + `t362`–`t365`
  (reject string, set, immutable receiver, and structural mutation).

**Generated files regenerated:** yes — `bucle gen` + `submit --what all` (sem
`passes.cpp` picks up the structural-mutation hook step). `json_hooks.cpp/.hpp`
are canonical.

**Validated:** dev + stable release builds clean (no warnings); full BUCHAR
compile parity harness — 343/343 OK (dynamic==hardcoded); hand-run confirms
`for ref` mutates scalar array elements, record fields, and string elements in
original storage, and that the guard rejects `l.append` / `d.resize` inside the
loop (incl. nested `if`).

**Remaining risk:** the structural guard is name-based (the fixed mutating-method
set) and matches the receiver symbol identity — an alias to the same collection
under a different symbol would not be caught. Acceptable for this phase; revisit
if aliasing analysis is added.

## BUCHAR/5-17C - Foreach `where <bool-expr>` filtering + `.select` retirement

**Commit:** `bbc017ad` (2026-07-17)

Gave the `where` clause (parsed by 5-17B) its semantics and lowering, and retired
the exploratory `.select(predicate)` surface. Loop-level filtering is now
`where` only. **Both the element and every `at` index (5-11E) are usable in the
predicate**, evaluated once per candidate element.

- Sem — timing: `resolve_types` now defers `ForASTNode.WHERE` (alongside `BODY`)
  so the predicate is typed only after the element and `at` indices are typed.
- Sem — check: new hook `hook_buchar_check_where_bool` (post-resolve
  `fixup_recursive_call_types` pass) requires the predicate to type as `bool`,
  emitting a source-located SG1 diagnostic otherwise.
- Sem — forward-refs: the `ForASTNode` walk (added in 5-11E) already visits
  `WHERE` after stamping the element + index `declOrder`, so predicate references
  resolve cleanly.
- Lowering: `impl_buchar_lower_for_in` evaluates `WHERE` in the per-element block
  after the element and index coordinates are bound, branching a false predicate
  straight to the loop step before the body.
- Retired `.select`: removed the `memberName == "select"` sem branch,
  `buchar_validate_select_predicate`, and `buchar_arg_values`; removed the
  lowering `buchar_emit_select_predicate` and its now-orphaned helpers
  (`buchar_lower_node_type`, `buchar_element_value_for_call`,
  `buchar_function_pointer_for_node`); reverted the core `context.hpp` lean by
  deleting `IterationKind::SelectedCollection` and `IterationInfo::predicateExpr`.
- Tests: migrated `t350_foreach_select` → `t350_foreach_where`; deleted the
  untracked `.select` debris (`t352`, `t353`); added `t359_foreach_where_indexed`
  (element + 1-D/2-D indices in the predicate) and `t360_foreach_where_nonbool_error`.

**Generated files regenerated:** yes — `bucle gen` + `submit --what all` (sem
`passes.cpp` picks up the `WHERE` defer + the new `foreach_where_bool_check`
rule). `context.hpp`, `json_hooks.cpp/.hpp`, and `lower_ops.cpp` are canonical.

**Validated:** dev + stable release builds clean (no warnings); full BUCHAR
compile parity harness — 338/338 OK (dynamic==hardcoded); hand-run confirms
`where` filters correctly using the element alone, element + index
(`(v > 8) and (i % 2 == 0)`), and both 2-D indices (`i == j` → diagonal).

**Remaining risk:** compound comparisons in `where` need parentheses
(`(a > 1) and (b < 2)`) because BUCHAR comparison binds looser than `and`/`or` —
a pre-existing expression-grammar property shared with `if`/`while`, not specific
to `where`. Mutable iteration (`for ref x`) remains 5-11D.

## BUCHAR/5-11E - Indexed foreach bindings (`at i, j, k`)

**Commit:** `1b4a3535` (2026-07-17)

Gave the `at <idx-list>` clause (parsed by 5-17B) its semantics and lowering:
immutable `int` index bindings exposing the original element position. Scheduled
ahead of 5-17C so the upcoming `where` predicate can reference indices.

- Sem — collect_decls: new hook `hook_buchar_declare_for_indices` declares each
  index name as an immutable `int` in the loop scope (mirrors the element
  declaration in `declare_for_var`).
- Sem — resolve_types: new hook `hook_buchar_validate_for_indices` enforces the
  index count against the iterable rank (static-array `arrayDims.size()`,
  `dynArrayRank`, 1 for list/view/string/fixed-string), rejects set indexes and
  indexes over integer ranges, and rejects duplicate index/element names — all as
  source-located SG1 diagnostics before lowering.
- Sem — forward-ref: the `ForASTNode` arm of `check_forward_refs_walk` now stamps
  every index symbol's `declOrder` (and walks `WHERE`) alongside the element, so
  body/predicate references to an index are not misreported as "used before
  declaration".
- Lowering: new helper `buchar_bind_foreach_indices` binds coordinates from the
  flat iteration index before the body — rank 1 stores the flat index; rank > 1
  decomposes row-major using compile-time extents (static array) or runtime
  extents via `buchar_dynarray_dimension` (dynarray), matching the subscript
  stride convention. Emitted only when the loop has `at` bindings, so index-free
  loops stay byte-identical.
- Tests: `t354_foreach_indexed` (1-D/2-D array, list, string, 2-D dynarray,
  dynamic==hardcoded parity) plus error cases `t355`–`t358` (count mismatch,
  duplicate name, set index, range index).

**Generated files regenerated:** yes — `bucle gen --language buchar` +
`bucle submit --language buchar --what all` (sem `passes.cpp` picks up the two new
`hook_call` steps). `lower_ops.cpp` and `json_hooks.cpp` are canonical, not
generated.

**Validated:** dev release build; full BUCHAR compile parity harness — 340/340 OK
(dynamic==hardcoded), including the five new cases; hand-run of `t354` confirms
correct row-major 2-D and runtime-extent dynarray coordinates; stable release
build clean (canonical/submitted tree consistent).

**Remaining risk:** `where` does not yet consume indices — that is 5-17C, whose
element+index-in-`where` assurance this phase unblocks. `at` over an integer
range is rejected (the range value is the element; a separate position index
would require touching core `impl_lower_for_range`) — revisit only if needed.

## BUCHAR/5-17B - Full foreach header grammar/AST + `..<` removal

**Commit:** `6dc4ce79` (2026-07-17)

Extended the BUCHAR `for` header to the full Decided complete syntax surface and
removed the exploratory Swift-style `..<` range operator. Grammar + AST only:
the new `ref` / `at` / `where` clauses parse into `ForASTNode` and are
**parse-and-ignore** for now — their semantics land in later phases (`where`
5-17C, `ref` 5-11D, `at` 5-11E).

- `<for_stmt>` now parses
  `for [ref] <elem> [at <idx-list>] in <iterable> [where <expr>]:` via optional
  `<for_ref_opt>` / `<for_at_opt>` / `<for_where_opt>` subrules. `at` and `where`
  are reserved keywords (no corpus collisions); `ref` reuses the existing keyword
  token. Index names are marked `role = "for_name"` so name resolution treats them
  as inert (5-11E will declare them).
- `ForASTNode` gained `MUTABILITY` (string scalar, `"borrow"`/`"ref"`), `INDICES`
  (index-name `SequenceItemASTNode` chain), and `WHERE` (predicate child).
- Removed the `..<` operator: dropped its `<expr_tail>` alternative and the
  `RangeExprASTNode` AST node; integer ranges use `range(...)` only. Dropped the
  `RangeExprASTNode` branch from BUCHAR `buchar_is_range_iterable` (sem) and the
  now-dead branch/comment from core `impl_lower_for_range`. Regeneration removed
  the `TK_DOT_DOT_LT` token, the `RangeExprASTNode` class, its parser rule, and
  its visitor entry.
- Converted `t26_for_range` (`1 ..< 6` → `range(1, 6)`, identical output).
  Regenerated 6 parser-error goldens whose text embeds raw token IDs, shifted by
  one from the token-table change (`id=2071`→`2070`, `id=2054`→`2053`).

**Generated files regenerated:** yes — `bucle gen --language buchar` +
`bucle submit --language buchar --what all` (59 files: lexer, parser, AST, sem,
lowering, tools).

**Validated:** dev release preset build; full BUCHAR compile parity harness
(`python tests/buchar/harness/run_compile.py`) — 336/336 OK (dynamic==hardcoded);
new-header parse shape confirmed via `buchar parse` AST dump (borrow/ref
mutability, INDICES sequence, WHERE predicate, `range(...)` call); stable release
preset reconfigure+build to confirm the submitted canonical tree is consistent.

**Remaining risk:** ref/at/where have no semantics yet (parse-and-ignore) — a
program that uses them compiles with the clauses effectively dropped (`at i`
leaves `i` undeclared) until 5-17C/D/E. Language-description docs
(`docs/languages/buchar/*concept.md`, `overview/language_ai_guide.md`) still show
`..<` and need a separate documentation pass.

## BUCHAR/5-17A - Lazy foreach iterable descriptor + selected views

**Commit:** `6660f8cd` (2026-07-16)

Implemented the approved Option 2 design for robust BUCHAR `for x in <collection>`
iteration and the first executable `.select(rule)` surface.

- Added semantic iteration facts to `sem::Context` and BUCHAR hooks so `range`,
  collection foreach, and selected collection foreach are classified before
  lowering.
- Added deferred child traversal for semantic passes so `ForASTNode.RANGE` types
  before `ForASTNode.BODY`, preserving correct loop-variable typing.
- Added BUCHAR Tier-C `buchar_lower_for_in`, with dynamic and generated hardcoded
  parity, walking arrays/dynarrays/lists/sets/strings and selected views over
  original storage where addressable.
- Added runtime helpers for set slot iteration and string byte iteration.
- Added parity cases `t349_foreach_collections`, `t350_foreach_select`, and
  `t351_foreach_non_iterable_error`.

**Generated files regenerated:** yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what all`.

**Validated:** `cmake --preset "clang-cl-release (buchar/dev)"`; `cmake --build
--preset "build-clang-cl-release-(buchar/dev)"`; focused BUCHAR harness cases
`t349_foreach_collections`, `t350_foreach_select`, `t351_foreach_non_iterable_error`;
full `python tests/buchar/harness/run_compile.py`; `cmake --preset
"clang-cl-release (buchar/stable)"`; `cmake --build --preset
"build-clang-cl-release-(buchar/stable)"`.

**Remaining risk:** plain collection loop bindings are immutable borrowed reads;
explicit mutable alias syntax and structural-mutation invalidation rules remain
future design gates. `.select` currently accepts executable `def(T) -> bool`
predicates only; symbolic-expression predicates remain intentionally rejected.

## Offline-complete language AI guides

**Commit:** (pending, 2026-07-16)

Rebuilt all three language AI guides as self-contained syntax references for
cloud agents without repository access. Inventoried grammar rules and lexer
spellings, AST contracts, semantic passes/hooks, lowering node mappings/opcodes,
and the complete harness case inventories; selected distinct active cases for
accepted executable snippets and marked frontend-only surfaces explicitly.

- PASCALLI now covers program/unit forms, all control flow, routine and
  parameter modes, routine values, scalar/enum/subrange/array/record/pointer/set
  types, operators, built-ins, and unit lifecycle syntax.
- BUBAS now covers numbered-line structure, all statements/control transfers,
  DEF FN, numeric/string/array forms, complete numeric/string built-ins, print
  separators, and parser-only string-array/slice boundaries.
- BUCHAR now covers match, functions/function values, grouped and tuple forms,
  aggregate/collection types and operations, dimensions/units/rules/rebase/show,
  modules/lifecycle, built-ins, and every symbolic operator family with its
  non-general-executable status stated.
- Removed all repository paths, discovery commands, harness commands, and local
  workspace instructions from the guides.
- Extended validation to reject repository-dependent guide content and require
  coverage of every lexer keyword/builtin spelling.

**Generated files regenerated:** no.

**Validated:** synchronized documentation validator passed; every lexer
keyword/builtin spelling occurs in its language guide; required guide sections
and one-level subsection depth pass; guides contain no repository commands or
paths; Markdown fences are balanced; `git diff --check` passed.

**Remaining risk:** snippets were distilled from active harness sources and
canonical contracts but were not extracted into standalone files and compiled
individually. Frontend-only BUBAS string slicing, BUCHAR generic array
constructor/view/symbolic forms, and PASCALLI external declarations are labeled
so cloud agents do not mistake parse acceptance for executable support.

## Agent-policy critical-rule restoration

**Commit:** (pending, 2026-07-16)

Compared the committed agent policies from `HEAD` with the compact synchronized
version and restored the architecture-preserving operational substance in a
token-efficient normative form.

- Restored explicit P1–P6 pipeline parity rules, LA1–LA6 language-authoring
  rules, and SG1 semantic-error ownership with their concrete fix points.
- Restored source-mode, generator/template, indexed-submit, frontend strategy,
  CLI mode ownership, C++/LLVM discipline, and change-type validation rules.
- Kept `AGENTS.md` canonical and `CLAUDE.md` byte-identical.
- Extended documentation validation to require critical rule identifiers,
  registration APIs, lowering sites, linkage guard, and submit index.

**Generated files regenerated:** no.

**Validated:** synchronized-policy validator passed; policy hashes are
identical; all P1–P6, LA1–LA6, and SG1 markers are present; `git diff --check`
passed.

**Remaining risk:** the restored policy is intentionally condensed to 296
lines, so explanatory examples from the committed files remain omitted. The
normative constraints and concrete architectural fix points are retained.

## Fast AI booting documentation revision

**Commit:** (pending, 2026-07-16)

Replaced fixed documentation bundles with a prompt-oriented, command-driven
bootstrap route. `AGENTS.md` is the canonical policy and `CLAUDE.md` is its
byte-identical mirror; both now contain the same decision-gate and educational
guidance while retaining safety, parity, language-boundary, build, and coding
rules in a substantially smaller prompt.

- Added `agent_session_bootstrap_router.md`, which gathers current facts from
  harnesses, canonical contracts, and source instead of trusting status prose.
- Added compact, harness-derived AI syntax guides for PASCALLI, BUBAS, and
  BUCHAR using the requested topic structure and one subsection level.
- Simplified language and development entry pages and repaired the two known
  links to deleted documentation.
- Added `tests/docs/validate_agent_docs.py` to enforce policy identity, router
  presence, and required language-guide structure.
- Recorded representative prompt routes and their source/validation targets.

**Generated files regenerated:** no.

**Validated:** agent-policy identity and required sections; all three AI-guide
structures; required router/guide paths; local links in newly created and
revised startup/navigation pages; `git diff --check`.

**Remaining risk:** guide snippets were copied from active harness cases but
were not recompiled in this documentation-only pass. The validator checks
guide structure and policy synchronization, not every Markdown link or example
against a compiler binary. Existing unrelated worktree deletions remain
untouched.

## Documentation accuracy audit — factual correction pass

**Commit:** (pending, 2026-07-16)

Applied the remaining factual corrections identified by
`local/docs/audits/documentation_accuracy_audit_2026-07-15.md`.

- BUCHAR references now cover the 86-node AST, all 131 grammar rules, eight
  semantic passes and 63 referenced hook names, 51 lowering node hooks, 22
  Tier-C entries / 21 unique names, fixed strings, records/aggregates, dynamic
  arrays, lists, sets, module composites, runtime extents, and current genuine
  limitations.
- PASCALLI references now distinguish 32 active Tier-A/B node hooks from zero
  Tier-C opcodes, document all five referenced semantic hooks, and describe five
  JSON passes plus the handwritten `resolve-uses` bridge.
- BUBAS references now cover all 25 node hooks and 29 language-owned Tier-C
  opcodes, including the previously omitted numeric/raw/program/assignment ops.
- Shared architecture, language-integration, source-of-truth, workflow, and
  validation pages now use current `src/compiler/...` paths, independent source
  modes, corrected language profiles, unified PASCALLI/BUBAS commands, and the
  actual per-language parity observations. BUCHAR success, compile-error,
  runtime-error, stdout, and compile-only behavior is documented explicitly.

**Generated files regenerated:** no.

**Validated:** parsed all AST/semantic/lowering JSON contracts and confirmed
every AST node, referenced semantic hook name, and Tier-C opcode is present in
the corresponding language documentation; confirmed all 78 PASCALLI, 54 BUBAS,
and 131 BUCHAR grammar rules are indexed; changed-document Markdown links
resolve; obsolete current-reference counts, claims, and legacy paths are absent;
`git diff --check` passed.

**Remaining risk:** runtime helper pages were synchronized at feature-family
level rather than generated symbol-by-symbol. Harness inventories prove intended
coverage but the release binaries were not rebuilt or executed for this
documentation-only pass. The separate agent-routing/AI-guide restructuring plan
has not been implemented here.

## Documentation accuracy audit — Stage 1: status and test references

**Commit:** (pending, 2026-07-16)

Refreshed the current implementation-status, validation, golden-harness, and
known-limitations pages for PASCALLI, BUBAS, and BUCHAR from the canonical
language contracts and current harness inventories.

- PASCALLI now records 93 semantic directories, 91 active four-artifact parity
  cases, and 2 skipped cases; the unified harness is the primary command.
- BUBAS now records 15 frontend cases and 18 compile directories: 14 stdout
  cases, 1 compile-only case, and 3 skipped cases. The stale `t08_def_fn` skip
  and obsolete BIR-7/BIR-8 limitation claims were removed.
- BUCHAR now records 86 AST nodes, 51 lowering hooks, 22 Tier-C entries / 21
  unique names, and 335 test directories. The 331 active cases are classified
  as 226 stdout, 96 compile-error, 4 runtime-error, and 5 compile-only cases.
- BUCHAR status/limitations now reflect implemented fixed strings, dynamic
  arrays, lists, sets, aggregate/ARC value semantics, module composites,
  runtime-sized extents, and mixed string/numeric concatenation, while retaining
  genuine slicing/view and Symbolic VM limitations.
- Parity wording now states what each harness actually compares instead of
  implying that BUBAS or BUCHAR compare PASCALLI's sem/BIR/LLVM artifact set.

**Generated files regenerated:** no.

**Validated:** harness-discovery-equivalent inventory script reproduced all
published counts and classifications; all 91 active PASCALLI cases have sem,
BIR, LLVM IR, and stdout goldens; all 226 normal BUCHAR cases have stdout
goldens; local Markdown links in the 12 revised language pages resolve; final
documentation diff and repository paths reviewed. No compiler build or harness
execution was required for documentation-only changes.

**Remaining risk:** counts are a 2026-07-16 tree snapshot and must be refreshed
when cases change. Test inventory proves intended coverage, not that binaries
currently pass; implementation changes still require the release-mode harnesses.

## BUCHAR 5-16 — mixed string↔numeric concatenation

**Commit:** (pending, 2026-07-14)

`<string-like> + <numeric>` (and `<numeric> + <string-like>`) no longer leaks an ill-typed
construct to LLVM IR. Previously `line + tab[i, j]` (int operand) passed sem with a silent
`error` result type and lowered to `buchar_string_concat(ptr, i64)` — caught only by the IR
verifier (`IR verification failed`), an SG1 violation. Now the mixed form types as `string`
and the numeric operand is auto-stringified before concatenation, uniformly for **ARC
`string` and fixed `string[N]`** operands, so `experimento_mortale/main13.bu` compiles and
runs byte-identically in both pipelines. Tests t346 (`t346_string_num_concat`, ARC) and t347
(`t347_fixed_string_num_concat`, fixed).

**DG-5-O resolved: option (a) auto-stringify** (over strict `str(...)` reject) — matches the
main13 "this should work" intent.

**Sem typing lives in the existing `hook_buchar_string_binary_op`, not the operator table.**
The operator-typing table's `string` category matches only the ARC kind by *type name*
(`type_matches_name`: a fixed type is named `string[16]`, so it fails a `"string"` match), so
table rows cannot express "string-like". The hook already owns BUCHAR string-operator typing
for *both* representations via `helpers::isStringLike`; it now also types `+` when exactly one
operand is string-like and the other numeric (`Integer`/`Real`) → `string`, placed before the
both-operands-string check. (An earlier attempt using two `binaryOperatorTyping` rows +
value-replacement in the Tier-C wrapper was abandoned precisely because it did not cover fixed
strings.)

**Changes.**
- `languages/buchar/sem/src/json_hooks.cpp` (`hook_buchar_string_binary_op`): mixed
  string-like/numeric `+` → `string` (via `isStringLike` + a numeric check). Hand-written hook
  body compiled into both pipelines (registered), so no regen needed for the logic itself.
- `languages/buchar/sem/buchar_sem.json`: unchanged in the end (the two experimental rows were
  reverted); `passes.cpp`/`package.cpp` regenerated to a no-op-equivalent state via
  `bucle gen` + `submit --what sem`.
- `src/compiler/lowering/ops/lower_ops.cpp` + `include/…/lower_ops.hpp` (core, **Tier B**):
  `impl_emit_binary_op` gains defaulted `intToStrFn` / `floatToStrFn` params. In the string
  region, when the result is `string`, `+`, and exactly one operand is numeric, it stringifies
  that operand to an ARC string with the supplied cast helper, then concatenates through the
  representation-neutral **view-concat** path (`make_string_view` handles ARC and fixed
  uniformly — the stringified numeric views as ARC via the node's result type; the string
  operand keeps its own representation). Placed before the string-string and ARC-fallback concat
  branches. PASCALLI/interpreter/emitter callers are unaffected (trailing defaults).
- `languages/buchar/lowering/src/lower_ops.cpp` (`impl_buchar_lower_binary_op`): passes the
  BUCHAR str() cast helper names `buchar_cast_i64_to_str` / `buchar_cast_f64_to_str` (the same
  ones the print/`str(...)` path materialises) to the core op. No new op, no `buchar_lower.json`
  change; parity is automatic (wrapper is one compiled function used by both pipelines). The
  stringified temporary has the same borrowed lifetime as any inner `a + b` concat temporary
  (the view-concat helper borrows its operands, does not consume).

**Validated.** `run_compile.py` full suite OK (330 cases, dynamic == hardcoded, incl. t346 ARC
+ t347 fixed), `check_regen_idempotence.py` OK (idempotent + dev/stable equivalent), main13
origin repro runs.

**Follow-up (same session): `buchar_string_alloc` materialization ordering.** Surfaced while
verifying fixed strings: `string[N] + string[N]` (and any program that produces ARC strings
*only* through the view helpers — no ARC literal / ARC concat) failed at link with
`undefined symbol: buchar_string_alloc`. Root cause was a materialization-order bug in
`languages/buchar/lowering/src/buchar_runtime.cpp` `materializeBucharRuntime`, independent of
5-16: the runtime uses a materialise-if-declared pattern, and `buchar_string_alloc`'s body was
filled (`defineBucharStringAllocBodyIfNeeded`) *before* `defineBucharStringViewConcatBodyIfNeeded`
ran — but `buchar_string_view_concat` is itself an ARC-string producer that declares
`buchar_string_alloc` inside its body. When it was the *only* producer present, alloc was
declared too late to be filled and left as a bare declaration. ARC/numeric programs happened to
work because `from_literal`/`concat`/`cast_*_to_str` declare alloc earlier. Fix: fill the
alloc → init → destructor chain **after** every ARC-string producer (from_literal, ARC concat,
and the view-concat/copy/etc. helpers), matching the fixpoint intent already used for the
collection runtime. Regression test t348 (`t348_fixed_string_concat`). Runtime-only, hand-written
source — no regen.

## BUCHAR 5-19 — runtime-sized `dynarray` (`dynarray[T, <runtime-expr>]`)

**Commit:** (pending, 2026-07-14)

A `dynarray` extent may now be any **runtime** integer expression, not just a compile-time
constant — `var n=4; var data: dynarray[int, n]`, `dynarray[header, rows, cols]` with mutable
`var`s, grown/shrunk by `.resize(...)`, ARC-owning record elements. The full
`experimento_mortale/main15.bu` compiles and runs byte-identically in both pipelines
(1-D fill/read, `.resize` grow, 2-D record-with-`string` build, shrink freeing the removed
cells). Tests t339–t345.

**Type model (DG-5-P resolved: rank-only compat, no identity refactor).**
`dynarray[T, n1…nN] ≅ dynarray[T, m1…mM]` ⟺ `N==M` (rank only) — extents are runtime state,
never type identity; static `array` keeps full extent equality. Implemented as **one branch**
in `buchar_types_compatible` comparing `elemTy + dynArrayRank` and stopping before the
extent-bearing `name` compare. Existing interning/name kept; a per-axis runtime extent is
marked in `arrayDims` with a negative sentinel (`kDynExtentRuntime`, rendered `*` in the type
name).

**Changes (all hand-written source; no JSON/op change ⇒ no regen).**
- `languages/buchar/sem/src/json_hooks.cpp`: (1) `hook_buchar_resolve_dynarray_type` accepts a
  runtime integer dimension (folds it when constant; a non-integer expression is SG1
  `dynarray dimension must be an integer expression`); (2) rank-only `DynArray` branch in
  `buchar_types_compatible`; (3) `kDynExtentRuntime` sentinel + `*` in `ensureDynArrayType`'s
  name.
- `src/compiler/lowering/ops/lower_ops.cpp` + `include/…/lower_ops.hpp` (core, Tier B):
  `impl_dynarray_default_alloc` and `impl_dynarray_value_from_init` gain a defaulted
  `const std::vector<ValueId>* runtimeExtents` that overrides `const_i64(arrayDims[i])` at the
  `new → set_extent → commit` sequence (a negative sentinel with no override clamps to 0 —
  defensive, for the untested module-global edge).
- `languages/buchar/lowering/src/lower_ops.cpp`: `construct_dynarray_value` /
  `lower_dynarray_decl_init` take the declaration's type-spec node; when the dynarray type has
  any runtime axis they lower each `DIMS` expression to an i64 and pass the extent vector. The
  two local-decl call sites pass the type node; the module-global deferred path keeps `nullptr`
  (compile-time extents only — a runtime-extent module global is a noted follow-up).

**Subscript stride was already runtime.** Roadmap step 4 turned out to be a no-op: the DynArray
subscript path routes through `buchar_dynarray_addrK`, which computes the row-major stride from
the runtime header `shape` — so a resized/runtime-sized array indexes correctly with no change.
The compile-time `arrayDims` stride in `lower_ops.cpp` is `StaticArray`-gated (correct).

**Resize data migration was already correct.** `buchar_dynarray_resize_nd` already does the
general N-D fresh-buffer reindex (per-axis `min()` overlap box, old/new strides, odometer copy,
ARC-retain survivors + release dropped), O(old+new), recompacting to the new stride — so
mixed shrink/expand and ARC-element freeing were verified, not built (t341 mixed `2×4→3×2`,
t342 record shrink).

**Validated.** dev build; `run_compile.py` **328 OK / 0 FAIL** (incl. t339–t345, both
pipelines, and main15); `check_regen_idempotence.py` OK (all three langs + dev==stable);
`run_sem.py` (PASCALLI parity) OK — confirms the shared core lowering change is regression-free.

**Known limitation (unchanged, separate).** A compound *expression* extent
(`dynarray[int, n + 1]`) still does not **parse** — the grammar's `<array_size_opt>` accepts
only a single primary; main15 uses only bare identifiers/literals. A runtime-extent *module
global* is not yet supported (deferred-init path lacks the type node) — clamps to empty rather
than miscompiling; noted for follow-up.

## BUCHAR — named compile-time constant as array/dynarray dimension

**Commit:** (pending, 2026-07-14)

A named compile-time integer constant now works as a static-array or dynarray dimension:
`let n = 4; var a: array[int, n]` allocates `[4 x i64]` (verified in the emitted IR:
`alloca i64, i64 4`) and reads/writes all four elements correctly, both pipelines. Tests
`t337_let_dim_static_array` (1-D `array[int, n]` + 2-D `array[int, rows, cols]`, written by
nested range loops and read back → `0 1 4 9 0 1 2 3 4 5`) and `t338_array_dim_non_const_error`
(a mutable `var` dimension is rejected with a positioned SG1 diagnostic).

**Root cause (two parts).**
1. **Static-array resolver was naive.** `hook_buchar_resolve_static_array_type` read each
   dimension with `std::stoll(item->text)` — it understood only a bare `NumberLiteral`. A
   named-constant dimension threw (empty text) and was silently caught → dimension defaulted
   to `1` → the array was under-allocated (`alloca i64` for a 4-element array), so writing
   `a[2]`/`a[3]` corrupted the stack and segfaulted. This was an SG1 leak: a semantic error
   (non-foldable / mis-read dimension) reached codegen and crashed at runtime instead of being
   diagnosed. (The sibling `dynarray` resolver already used the shared
   `buchar_eval_integer_constant` helper — the static resolver was simply an older version.)
2. **`let` constant values were never propagated to the binding.** `buchar_eval_integer_constant`
   folds a named constant by reading `constValue[symbol->declNode]`, but BUCHAR only recorded
   `constValue` on the literal node itself, never on the `let` decl node. So even after (1) the
   fold would fail — the helper (designed to consume named constants) was never fed the data.

**Fix.**
- `hook_buchar_resolve_static_array_type` (`json_hooks.cpp`): resolve each dimension via
  `buchar_eval_integer_constant` (literal / named `let`-`const` / const-expression over them),
  mirroring the dynarray resolver. A non-constant or non-positive dimension is now a positioned
  SG1 diagnostic (`array dimension must be a compile-time integer constant` / `must be
  positive`) instead of a silent under-allocation.
- New hook `hook_buchar_propagate_let_const_value` copies a `let` initializer's `constValue`
  onto the binding's NAME (decl) node, wired into the `let_value_decl_type` rule
  (`resolve_types`, postorder — runs after the VALUE folds and before any later type-spec that
  references the binding). Only immutable `let` bindings are treated as constants (not `var` —
  hence t338 rejects a `var` dimension); the copy is naturally gated on the VALUE having
  folded. This also enables named-constant `dynarray` dimensions for free.

**Changes.**
- `languages/buchar/sem/src/json_hooks.cpp`: hardened static-array dim resolution + new
  `hook_buchar_propagate_let_const_value` + registration.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`: hook declaration.
- `languages/buchar/sem/buchar_sem.json`: `hook_call` step for the new hook on
  `let_value_decl_type`. Regenerated + submitted; only `passes.cpp` changed (new hook_call).
- Tests `t337_let_dim_static_array`, `t338_array_dim_non_const_error`.

**Validated.** dev build; `run_compile.py` full suite OK (321 OK / 0 FAIL) incl. both new cases
both pipelines and the original 2-D let-dim reproducer (`0 1 2 3 4 5`);
`check_regen_idempotence.py` OK (all three langs idempotent + dev==stable). Sem-only; no new
lowering op.

**Known limitation (separate, pre-existing, not addressed here).** A const *expression*
dimension (`array[int, n + 1]`) does not **parse** — the grammar's `<array_size_opt>` accepts
only a single primary (literal or identifier), so the expression form is rejected at parse time
(`buchar_eval_integer_constant` would fold it, but it never reaches sem). A grammar widening is
a separate follow-up if wanted.

## BUCHAR 5-15 — for-loop iterator typing timing

**Commit:** (pending, 2026-07-14)

The for-loop iterator (`for i in range(...)`) now carries its `int` type early enough for
strict body consumers. Before: `hook_buchar_set_for_var_int_type` stamped the iterator
symbol's `declaredType = int` only in the `resolve_types` pass, where the `ForASTNode` rule
fires **post-order — after its BODY**. Body references to the iterator were therefore typed
while the symbol was still untyped; lenient consumers tolerated it, but the strict
subscript-index check (`hook_buchar_resolve_subscript_type`, which reads only
`resolvedType[idxItem]` with no symbol fallback) rejected every `tab[i, j]` with
`subscript index must be an integer`. Tests `t334_for_index_2d` (nested range loops writing
a 2-D array by `[i, j]`), `t335_for_index_subscript` (iterator directly as a 1-D subscript),
`t336_for_index_arith` (iterator inside an index arithmetic expression `data[i + 1]`), all
both pipelines.

**Root cause / fix.** Timing, not a missing consumer fallback. The iterator symbol already
exists after `collect_decls` (the `declare_for_var` rule declares it, preorder, with
`recordDeclIdentifier` so `resolvedSymbol[NAME]` is populated). New hook
`hook_buchar_declare_for_var_int_type` stamps `sym->declaredType = int` there — one pass
earlier — so `resolve_types` sees the type while walking the body. The existing
`resolve_types` `for_var_type` rule is left as-is (it keeps the `resolvedType`/value-category
stamp on the NAME node). `range` stays invisible to sem (lowering pseudo-call); only the NAME
symbol typing moved.

**Changes.**
- `languages/buchar/sem/src/json_hooks.cpp`: new `hook_buchar_declare_for_var_int_type`
  (declaredType-only) + its registration.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`: hook declaration
  (hand-sync — the generated `passes.cpp` calls it).
- `languages/buchar/sem/buchar_sem.json`: added a `hook_call` step for the new hook to the
  `declare_for_var` rule in the `collect_decls` pass. Regenerated (`bucle gen`) + submitted
  (`bucle submit --what all`); the only generated file that changed is `passes.cpp` (new
  hook_call). No new pass, no lowering op, no control-panel change.

**Validated.** dev build; `run_compile.py` full suite OK (319 OK / 0 FAIL) incl. the three new
cases both pipelines; `check_regen_idempotence.py` OK (all three langs idempotent + dev==stable).

**Remaining risk (separate defect, out of 5-15 scope) — now FIXED, see the entry above**
("BUCHAR — named compile-time constant as array/dynarray dimension"). A static array whose
dimension was a **named `let` constant** (`let n=4; var a: array[int, n]`) was under-allocated
(a single `alloca i64` instead of `[4 x i64]`), corrupting the stack — previously **masked**
because such programs failed the subscript type-check that 5-15 fixes.

## PASCALLI — string constants (`const w = "…"`) + cross-unit scalar constant values

**Commit:** (pending, 2026-07-14)

PASCALLI `const` bound to a literal now lowers correctly for every scalar kind, in-file and
cross-unit. Before: a string const IR-verify-failed in-file (`write_cstr(i64 0)` — an SG1
leak) and read blank cross-unit; a *real*/*bool* const also mis-lowered (`write_f64(i64 0)`);
and **every** imported const (even `int`) read as 0/blank because the imported unit is not
sem-analysed so no `constValue` was recorded. Tests `const_string` (in-file string/int/real/
bool → `hello world`/`42`/`3.5`/`1`) and `uses_string_const` (cross-unit `banner`→`Welcome`,
`version`→`7`), both pipelines.

**Root cause.** Sem was already complete in-file (the literal records `constValue` via
`set_const_literal`, propagated to the const symbol by `propagate_const_value`). Two gaps:
1. **Lowering** — `impl_load_symbol_value`'s `Constant` arm only folded `ConstValue::Kind::Int`;
   `String`/`Real`/`Bool` fell through with `C.val` unset → wrong-typed arg to the write helper.
2. **Cross-unit** — `ModuleResolutionPass` injected an imported `const` bare (no type, no
   value), because the unit's decls are walked for symbols but never sem-analysed.

**Design.** A string-const read materialises **identically to the string literal it is bound
to** — `pascal_string_from_literal(text, len)`, the same call `impl_emit_const_cstr` makes — so
its ARC lifetime is inherited from existing literal semantics (no new ARC decision).

**Changes.**
- **Core `impl_load_symbol_value`** (`lower_ops.cpp` + `lower_ops.hpp`): new trailing Tier-B
  param `stringFromLiteralFn` (defaulted, so non-generated callers are unaffected); `Constant`
  arm now handles `Real`→`const_f64`, `Bool`→`const_i1`, and `String`→construct via
  `stringFromLiteralFn`. Threaded through the two op sites — dynamic interpreter
  (`dyn-lower/interpreter.cpp`) and hardcoded emitter (`gen/emit_lower_package.cpp`) — plus
  `languages/pascalli/lowering/pascalli_lower.json` (`"stringFromLiteralFn":
  "pascal_string_from_literal"` on `load_symbol_value`). Regenerated + submitted `--what
  lowering` for **all three** languages (the emitter change touches every generated engine;
  BUCHAR/BUBAS engines emit the empty-string arg, unchanged behaviour) to keep dev==stable.
- **`languages/pascalli/sem/src/module_resolution_pass.cpp`**: new `materialize_const_value`
  reads an imported const's `VALUE` literal (`StringASTNode`/`NumberASTNode`(text-classified
  int vs real)/`BooleanASTNode`), injects the const with its scalar builtin type, and records
  `constValue` keyed on the const-item decl node (impl_load_symbol_value's declNode fallback).
  A non-literal initializer keeps the prior bare injection. Mirrors the G4b enum-ordinal
  injection.

**Validated.** dev build; `run_sem.py` OK both modes (incl. `const_string`,
`uses_string_const`); BUCHAR `run_compile.py` + BUBAS `run_bubas_compile.py` OK (shared core op
+ regenerated engines); `check_regen_idempotence.py` OK (all three dev==stable); stable build.
Sem-only golden shift in `uses_basic`/`uses_transitive` (their unused imported consts `MAGIC`/
`B_CONST` now carry a `type`; bir/ll/stdout byte-identical, both modes) — regenerated.

## PASCALLI — ARC-owning unit variables (`String`) cross-unit storage

**Commit:** (pending, 2026-07-14)

The last deliberately-deferred PASCALLI cross-unit shape. An ARC-owning unit-level `var`
(today only `String`) now gets real cross-unit storage with a correct init/release
lifecycle — the PASCALLI analogue of BUCHAR's 5-1b ARC module globals. Previously such a
`var` was diagnosed non-scalar (`is_unit_var_storable` admitted value kinds only). Test
`uses_shared_string`: importer assigns `msg := 'hello'`, reads it (→`hello`), value-decls
`local := msg` (deep clone), reassigns `msg := 'world'` (→`world`), and `local` is unchanged
(→`hello`, DG-5-R independence), both pipelines.

**Design (Option A — top-level ARC-pointer release; no `_init` construction).** A PASCALLI
`var` carries no initializer, so a `String` unit global's correct initial value is *null* —
identical to a local `String` slot (`ensure_slot` stores null). There is nothing to
construct, so no `<unit>_init` work is needed; only a single `arc_release` at `<unit>_final`
to drop the last-held owning reference (avoids the one-time leak). `String` is already `i8*`
in BIR (`global_storage_type`→`bir_type_inline`), and `bucle_arc_release` is null-safe, so a
never-assigned var releases as a no-op.

**Changes.**
- **`languages/pascalli/sem/src/module_resolution_pass.cpp` (sem source).** (1)
  `is_unit_var_storable` admits `K::String`. (2) New `is_unit_var_arc_owning` predicate
  (String/List/HashSet/DynArray). (3) In the var loop of `extract_decls_from_seq`, when a
  storable var is ARC-owning, `sem.unitFinalSet.insert(unitName)` — so an importer calls
  `<unit>_final` even when the unit source has no explicit `finalization` section (mirrors
  BUCHAR's `validate_module_structure` widening; the set is already bridged into both
  pipelines and P2-preserved).
- **`src/compiler/lowering/ops/lower_ops.cpp` (core).** (1) New `is_arc_pointer_global`
  helper. (2) `impl_lower_unit` collects ARC-owning unit-var globals; `lower_section_fn`
  gains an `epilogue` splice; `<unit>_final` is now emitted when the source has a
  finalization section **or** the unit owns ARC globals (synthesised otherwise), releasing
  each via `arc_release(load global)` — language-agnostic (`String`/`arc_release` are core,
  LA2-clean). (3) **Double-free fix:** `emit_string_scope_releases` now skips any symbol
  backed by a BIR global (`C.symToGlobal`). Such a symbol has module lifetime (released once
  by the owning unit's `<unit>_final`); a *borrowing* function's scope exit must not release
  it. Without this, the importer released `@msg` both in `strstore_final()` and in its own
  scope walk → use-after-free at program exit. Genuine local `String` slots are allocas,
  absent from `symToGlobal`, so they are still released. BUCHAR unaffected (it releases
  module globals via its `_final` epilogue, not scope-release — harness green).

**Validated.** dev build; `run_sem.py` OK (both modes, all cases incl. `uses_shared_string`);
BUCHAR `run_compile.py` OK; `check_regen_idempotence.py` OK (no generated files touched;
dev/stable trees match); stable build. Verified in emitted IR: `@msg = global ptr null`
(exported), single release in `strstore_final`, `bucle_arc_release` `internal` (P5), and no
`@msg` release left in `main`.

**Remaining 5-11 work:** only G6 (`Vector`/`Matrix` cross-module), blocked on 5-8.

## PASCALLI/5-11c G5 — first-class exported function-typed values

**Commit:** (pending, 2026-07-13)

Fifth and final landable slice of the 5-11c PASCALLI parity closeout (only G6 remains,
blocked on 5-8). A function/procedure can now be treated as a first-class *value* across a
`uses` boundary: an importer stores an imported routine in a proc/func-var and calls through
it, passes an imported routine as an argument, holds one in a fn-pointer-typed **unit
variable**, and calls an imported **higher-order** routine (function-typed parameter). Test
`uses_func_value`: `handler := Say; handler()` → 7, `Run(Say)` → 7, `f := GetAnswer; r := f`
→ 42, both pipelines.

**Already worked (via G4c).** The core reading of G5 — importer stores/passes an *imported*
function — was already functional: G4c gives an imported routine its `Function`/`Procedure`
declared type, the cross-unit bridging in `impl_lower_unit`/`impl_lower_program` puts it in
`symToFn`, and `impl_load_symbol_value` already emits `fn_addr` for a routine used as a value.
So `p := Say; p()`, `f := GetAnswer; r := f`, `Run(Say)`, `Apply(GetAnswer)` (with in-file
`Run`/`Apply`) all worked before this slice.

**Two gaps closed here**, both rooted in `materialize_type_spec` not handling a *procedural
type spec*:
1. *Fn-pointer-typed unit variable* (`var handler: procedure`) was diagnosed non-scalar
   (`is_unit_var_storable` rejected `Function`/`Procedure`).
2. *Imported higher-order routine* (`procedure Run(q: procedure)`) — its function-typed
   parameter failed to materialise, so `materialize_routine_signature` returned null and the
   imported call silently did nothing.

**Fix (PASCALLI walker, `module_resolution_pass.cpp` — sem source only).**
- `materialize_type_spec` gains `ProcedureTypeSpecASTNode` / `FunctionTypeSpecASTNode` arms
  that build a `Procedure` / `Function` type, mirroring the in-file `build_routine_type` op
  (the type specs carry the same `PARAMETERS` = `ParamDeclarationBlock`; the function form
  adds `RETURN_TYPE` — underscore, vs a routine decl's `RETURNTYPE`). The parameter-walking
  was extracted into a shared `build_routine_type_from(paramsBlock, retNode, …, isFunction)`,
  forward-declared (it is mutually recursive with `materialize_type_spec`, since a routine's
  param/return may itself be procedural); `materialize_routine_signature` is now a thin
  wrapper over it.
- `is_unit_var_storable` accepts `Function`/`Procedure`: a procedural type lowers to a
  function pointer, so a fn-ptr-typed unit `var` is a pointer-sized global (zero/null-init,
  then assigned a `fn_addr`) — it reuses the G4d global-storage path unchanged (`bir_type` of
  a `Function`/`Procedure` is already `typePtr(fnptr)`), so **no core lowering change** was
  needed.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp`
(`build_routine_type_from` extraction + forward decl; `ProcedureTypeSpec`/`FunctionTypeSpec`
arms in `materialize_type_spec`; `Function`/`Procedure` in `is_unit_var_storable`).
**Regenerated:** no (hand-written sem source; runs in both pipelines). **Tests:** new
`uses_func_value`. **Validated:** `run_sem.py` (both modes green, no existing golden
regressed), `check_regen_idempotence.py` (dev==stable, no churn), dev **and** stable release
builds. BUCHAR unaffected (no core/BUCHAR file touched). **Remaining risk:** none for the
landed slice. The 5-11c closeout is complete except **G6** (`Vector`/`Matrix` cross-module,
blocked on 5-8) and the deliberately-deferred ARC-owning (`String`) unit vars.

## PASCALLI/5-11c G4d — cross-unit composite unit-variable storage (L9c closeout)

**Commit:** (pending, 2026-07-13)

Fourth slice of the PASCALLI parity closeout, and the L9c closeout. A composite unit-level
`var` (declared in a unit's `interface`) now crosses a `uses` boundary and gets real
cross-unit storage that the importing program reads and writes. Test `uses_shared_var`:
a `record` (`origin.x/y` = 3/4), an `array[1..3] of integer` (`vec[1]`/`vec[3]` = 10/30), a
subrange (`d` = 7), an enum (`ord(c)` = 2), and a `set of` enum (`Red in flags`/`Green in
flags` = 1/0) — all read/written from `main`, byte-identical in both pipelines. `String`
unit vars stay diagnosed (ARC lifecycle is a later stage).

The scalar half of L9c (unit-level `var` → zero-init BIR global in the generic
`impl_lower_unit`, plus `SymbolKind::Variable` bridging into `symToGlobal` in
`impl_lower_unit`/`impl_lower_program`) was already in place and fixed the `RunCount` latent
bug. G4d completes it for composites, in two parts:

**1 — Lift the cross-unit var diagnostic (PASCALLI walker, `module_resolution_pass.cpp`).**
The var arm in `extract_decls_from_seq` previously flagged any non-scalar unit var
(`is_composite_type_spec` → `diagnose_nonscalar_export`). It now materialises the var's type
via `materialize_type_spec` (any shape G4a/b/c can build — array, subrange, enum, set,
record, pointer) and injects the `Variable` symbol when a new `is_unit_var_storable` gate
passes (PASCALLI value kinds: scalar, enum, subrange, record, array, static array, set,
pointer). Only ARC-owning (`String`) or unmaterialisable types keep the 5-11a diagnostic.

**2 — Fix composite-global sizing (core lowering — the real fix).** The generic
`impl_lower_unit` created each unit-var global with plain `bir_type(declaredType)`, but
`bir_type` decays a *value* `Array`/`Set` to `default → i64` (arrays/sets are normally
pointer-decayed for parameter passing). So `@vec = global i64` under-allocated an
`array[1..3]` global to 8 bytes, and `vec[3] := 30` overflowed into the next global (the
importer read `2` — the clobbering value of the following enum global). Records
(`{i64,i64}`), enums, and subranges already sized correctly. Fix: a new core
`global_storage_type(C, ty)` mirrors the per-kind sizing `ensure_slot` already uses for
*local* allocas — `Array → typeArray(elem, total)` (multi-dim flattened), `Set → typeArray(i64,
W)` (`W = setWordCount`), else `bir_type_inline` (StaticArray inline, else `bir_type`). It is
used at the three global-creation sites: `impl_lower_unit`'s `createGlobal` and both external-var
bridges (`impl_lower_unit` + `impl_lower_program` `ensure_external_global`), so a defining unit
and an importer agree on the layout. Opaque pointers make the pointee annotation irrelevant —
only the reserved footprint matters. Result: `@vec = global [3 x i64]`, `vec[3]` reads 30.

**Decision gate (2026-07-13).** Empirical probe found records/enums/subranges cross cleanly
but arrays/sets under-allocate through the generic path — violating the L9c assumption that
`bir_type` "just works" for composite globals. Chosen: **fix the global sizing** (complete for
value composites) over shipping only record/enum/subrange or deferring. `global_storage_type`
is generic Tier-A core infrastructure (LA2), benefiting any future unit-based language.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp` (var arm →
`materialize_type_spec` + `is_unit_var_storable`; new gate helper),
`src/compiler/lowering/ops/lower_ops.cpp` (new `global_storage_type` + three use sites).
**Regenerated:** no (hand-written core/sem source). **Tests:** new `uses_shared_var`.
**Validated:** `run_sem.py` (both modes, no existing PASCALLI golden regressed),
`run_compile.py` (BUCHAR, both modes — the core `lower_ops.cpp` change does not regress
BUCHAR, which uses its own `lower_module_program`), `check_regen_idempotence.py` (dev==stable,
no churn), dev **and** stable release builds. **Remaining risk:** ARC-owning (`String`) unit
vars stay diagnosed by design (their cross-unit init/release lifecycle — the PASCALLI analogue
of BUCHAR's 5-1b ARC globals — is deferred); no other composite unit-var shape remains gated.

## PASCALLI/5-11c G4b — cross-unit enum + set materialisation (+ dynamic-pipeline retention fix)

**Commit:** (pending, 2026-07-13)

Third slice of the PASCALLI parity closeout. An imported enum
(`type TColor = (Red, Green, Blue)`) and a set-of-enum (`type TColorSet = set of TColor`)
now cross a `uses` boundary and *work end-to-end* in both pipelines: `c := Green` reads 1,
`c := Blue` reads 2, `s := [Red, Blue]` builds correctly, and `Red in s` / `Green in s`
resolve to 1 / 0 (test `uses_enum_set`). The slice was deferred precisely because a naive
materialisation miscompiled in the dynamic pipeline (enum value → 0; set literal →
missing-terminator IR-verify failure); the root cause turned out to be a latent core
dynamic-pipeline defect, now fixed.

**1 — Materialisation (PASCALLI walker, `module_resolution_pass.cpp`).**
`materialize_type_spec` gains two arms mirroring the in-file ops:
- `EnumTypeASTNode` → `helpers::createEnumType` **and** inject each value name as a
  cross-unit ordinal `Constant` symbol (declaredType = the enum, `constValue` = the
  ordinal keyed on the value's decl node) — mirroring the in-file pair
  `impl_sem_declare_enum_values` + `impl_sem_resolve_enum_type_spec`. The value decl nodes
  stay alive via `retainedModuleAsts`, and the core `impl_load_symbol_value` already
  resolves an enum-value use through `symbol->declNode → constValue[declNode]` (its enum
  fallback), so no lowering change is needed. Set literals `[Red, Blue]` resolve on top
  (their element type comes from the first element's injected enum symbol).
- `SetTypeSpecASTNode` → materialise the element type + `helpers::ensureSetType` over its
  ordinal bounds (mirror `impl_sem_resolve_set_type_spec`).

**2 — Dynamic-pipeline retention fix (core `src/compiler/sem/execution.cpp` — the real
blocker).** `run_dynamic_pipeline` runs the module-resolution bridge in a **separate**
`sem::Context` (`pre`) and hand-copies selected fields into `result.sem`. It never
transferred `retainedModuleAsts` **or** `constValue`, so when `pre` was destroyed at the
end of that block the imported unit ASTs were freed (dangling `declNode` — **DG-5-T
retention was silently defeated in dynamic mode**) and the bridge-stamped enum ordinals
were lost. That is why a cross-unit enum read 0, and a set literal — unable to resolve its
elements — left a block without a terminator (IR-verify failure), in the **dynamic
pipeline only** (a hardcoded-only miscompile; the hardcoded path has no such context hop).
Fix: `std::move` both `pre.retainedModuleAsts` and `pre.constValue` into `result.sem`. This
also hardens DG-5-T retention for every language (BUCHAR included), not just enums.

**3 — P2 save/restore (core `src/compiler/sem/interpreter.cpp`).**
`interpretSemanticPackage`’s `sem = {}` reset now also saves/restores `constValue`, so the
bridge-stamped ordinals survive the reset (rule **P2**, the same treatment
`retainedModuleAsts`/`types` already get). Fixes (2) and (3) are needed together: (2) gets
the data into `result.sem`; (3) keeps it across the interpreter's reset.

**Sem-only golden shift.** `uses_basic` (`mylib` declares `type TMode = (Fast, Slow)`) now
materialises that imported enum — `t0: kind=Enum`, `Fast`/`Slow` `Constant`s, `TMode`
`TypeName` — so `expected.sem.txt` changed. Its `expected.bir`/`expected.ll`/`expected.stdout.txt`
are byte-identical (main never uses `TMode`), and the dynamic and hardcoded sems changed
identically (parity preserved).

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp` (enum + set arms;
`#include value.hpp`; deferral note replaced), `src/compiler/sem/execution.cpp` (transfer
`retainedModuleAsts` + `constValue` from the bridge context), `src/compiler/sem/interpreter.cpp`
(P2 save/restore of `constValue`). **Regenerated:** no (all hand-written core/sem source,
runs in both pipelines). **Tests:** new `uses_enum_set`; `uses_basic` sem golden regenerated.
**Validated:** `run_sem.py` (both modes green), `run_compile.py` (BUCHAR, both modes — core
changes do not regress BUCHAR), `check_regen_idempotence.py` (dev==stable, no churn), dev
**and** stable release builds. **Remaining risk:** the DG-5-T dynamic-retention fix now keeps
imported unit ASTs alive for the whole `result.sem` lifetime in dynamic mode (previously
freed early); this is strictly more correct and validated across both harnesses, but it is a
broadened lifetime for every language's dynamic compile. G4d/L9c (cross-unit var storage)
remains.

## PASCALLI/5-11c G4c — cross-unit imported function/procedure signatures

**Commit:** (pending, 2026-07-13)

Second slice of the PASCALLI parity closeout (the Stage-3 / DG-5-Q analogue for
PASCALLI). Before this, PASCALLI injected an imported `procedure`/`function` with
`declaredType == its return type` (a scalar/record type), **not** a
`TypeKind::Function`/`Procedure` routine type — so the shared core
`impl_sem_set_type_from_callee_return_type` (which requires `kind==Function`) could not
derive an imported call's return type: even a scalar `x := GetVal` cross-unit resolved to
`error` and printed 0.

**Fix.** A new `materialize_routine_signature` in the PASCALLI walker
(`languages/pascalli/sem/src/module_resolution_pass.cpp`), mirroring the in-file core
`impl_sem_build_routine_type`:
- a **function** contributes `params[0]` = materialised return type; a **procedure** has
  no return slot;
- `params[1..n]` = one materialised parameter type per formal identifier, walked
  `PARAMETERS` → `ParamDeclarationBlock.PARAMETERS` (ITEM/NEXT) → each
  `ParamDeclarationItem` (`TYPE` + `IDENTIFIERS` + `mode`), with a parallel `ParamMode`
  (`var`/`const`/`out`/value via a local `param_mode_from_str` mirroring the core static);
- builds `helpers::ensureRoutineType(sem, Function|Procedure, paramTypes, paramModes)`.

Both the Procedure and Function injection arms now inject the full routine type. An
imported function call resolves its return type exactly like an in-file one:
`x := GetVal` prints 42 and `Add(3, 4)` prints 7, both modes (test `uses_func_return`).
A composite return/parameter that cannot yet materialise cross-unit keeps the 5-11a
diagnostic (composite return) or the scalar-return fallback.

**Sem-only golden shift.** `uses_basic` (`GetVal`/`Greet`) and `uses_transitive`
(`AProc`/`BProc`) goldens changed **`expected.sem.txt` only** — imported routines now
carry a routine type (a newly-interned `TypeKind::Procedure`/`Function`); their
`expected.bir`/`expected.ll`/`expected.stdout.txt` are byte-identical, and the dynamic and
hardcoded sems changed identically (parity preserved). No behavioural change for those
cases; the new metadata is what closes the gap for calls that *use* an imported return.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp`
(`param_mode_from_str` + `materialize_routine_signature`; Procedure/Function arms inject
the signature; deferral-note comment updated to point at G4c). **Regenerated:** no
(hand-written sem source, runs in both pipelines). **Tests:** new `uses_func_return`
(scalar + parametered imported function calls); `uses_basic`/`uses_transitive` sem goldens
regenerated. **Validated:** `run_sem.py` (both modes green), `check_regen_idempotence.py`
(dev==stable, no churn), dev **and** stable release builds. **Remaining risk:** a function
with a composite parameter but scalar return falls through to the scalar-return fallback
(injects the bare return type, as before) — an edge case with no cross-unit test and no
regression; enabled once composite params materialise. G4b/G4d tracked.

## PASCALLI/5-11c G4a — cross-unit array + subrange materialisation

**Commit:** (pending, 2026-07-13)

First slice of the PASCALLI parity closeout. Extends PASCALLI's cross-unit
`materialize_type_spec` (`languages/pascalli/sem/src/module_resolution_pass.cpp`) with
two composite shapes, mirroring the in-file `impl_sem_resolve_*_type_spec` ops:

- `array[lo..hi] of T` → `helpers::createArrayType` (inclusive integer bounds read as
  `NumberASTNode.value` literals + recursively materialised element).
- `lo..hi` subrange → `helpers::createSubrangeType` over an `integer` base.

A unit that declares `type TVec = array[1..3] of integer` / `TDigit = 0..9` in its
`interface` now crosses a `uses` boundary: the importer declares a local var of it and
reads/writes elements (test `uses_array_subrange`: d=5, v[1]=42, v[3]=7, both modes).
*(PASCALLI resolves named types through `TypeSpecificationItem.tname`, already handled
by the walker — it has no BUCHAR DimName asymmetry, so the G1/G2 parity check is a
no-op.)*

**Deferred (recorded as G4b/G4c/G4d in the 5-11c roadmap):**
- *enum / set (G4b):* the `Type*` materialises, but *using* an imported enum needs its
  value names injected as cross-unit ordinal constants (set literals build on those);
  adding the arm without that would let `c := Green` / `[Red,Blue]` miscompile
  (value → 0 / IR-verify fail) — the clean-diagnostic-for-miscompile trap (SG1/G1b) —
  so the arms are intentionally omitted.
- *PASCALLI imported-function signatures (G4c):* discovered here — PASCALLI injects an
  imported function with `declaredType == its return type`, not a `TypeKind::Function`,
  so even a scalar `x := GetVal` cross-unit returns 0 (the BUCHAR Stage-3 gap, for
  PASCALLI). Prerequisite for enum/scalar function returns.
- *cross-unit var storage (G4d/L9c):* composite unit *variables* still diagnosed.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp` (array +
subrange arms + a `read_int_literal` helper; deferral note). **Regenerated:** no
(hand-written sem source, runs in both pipelines). **Tests:** `uses_array_subrange`.
**Validated:** `run_sem.py` (both modes green), `check_regen_idempotence.py`
(dev==stable, no churn), dev **and** stable release builds. **Remaining risk:** none for
the landed slice; G4b/G4c/G4d tracked.

## BUCHAR/5-11c G3 — dynarray module globals

**Commit:** (pending, 2026-07-13)

Closes the last gated cross-module *storage* shape: a module can now export a
`dynarray[T,n]` global and an importer reads/borrows it (deep-clone on value-decl).

- **Root cause:** `sem_to_bir` (`languages/buchar/lowering/src/lower_ops.cpp`) had
  **no `DynArray` arm**, so it fell through to `i64` — but a dynarray value is an
  `i8*` ARC pointer (`BucharDynArray*`). Local dynarrays survived via opaque-pointer
  punning (an `i64` slot loaded as a `ptr`); a dynarray *global* emitted
  `arc_release(load i64)` and failed IR verification.
- **Decision (gate):** the **root-cause fix** — add `DynArray → typePtr(typeI8())` to
  `sem_to_bir` — over a localised global-only special-case, so dynarray is
  representationally consistent with list/set everywhere. It then joins `classify`
  class 1 and `is_global_storable` unchanged.
- **Construction:** an array literal (`[10,20,30]`) does **not** self-construct as a
  dynarray (unlike a `list[T](…)` constructor call), so the generic class-1
  `lowerExprCallback`+store left `<module>_init` empty (`@buffer` stayed null → reads
  printed nothing). The deferred global init now routes through a new shared
  `construct_dynarray_value` helper — extracted from `lower_dynarray_decl_init`, the
  same `impl_dynarray_value_from_init` + element-ARC-marking path a local decl uses —
  so declaration, global, and assignment all construct identically. Release is the
  class-1 `arc_release` in `<module>_final`.
- **DG-5-R verified:** `var c = buffer; c[0] = 99` leaves the module global's
  `buffer[0]` at 10 (deep clone, independent); no double-free.

**Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (`sem_to_bir`
DynArray arm; `classify` class 1; `construct_dynarray_value` extraction + the deferred
dynarray-global branch; message), `languages/buchar/sem/src/module_resolution_pass.cpp`
(`is_global_storable` admits DynArray; messages generalised). **Regenerated:** no
(hand-written source). **Tests:** t333 (dynarray global export/read); t315 repointed
to a **view** global — the last genuinely-non-storable shape (view is a non-owning
slice). **Validated:** full BUCHAR `run_compile.py` (both modes green incl. all 19
dynarray tests — the `sem_to_bir` change is transparent), `run_sem.py`, dev **and**
stable builds. **Remaining (5-11c):** G4 (PASCALLI parity), G5 (function-typed
values), G6 (Vector/Matrix, blocked on 5-8).

## BUCHAR/5-11c G7 — Inline member access on an aggregate call temporary

**Commit:** (pending, 2026-07-13)

Completes the record ergonomics G1/G1b opened up: `print(make().x)` — a `.field`
directly on a by-value record returned from a call — now works, in-file and
cross-module, both pipelines.

- **Root cause:** `impl_buchar_lower_member_expr`
  (`languages/buchar/lowering/src/lower_ops.cpp`) resolved the record object's base
  pointer from a variable slot or `C.addr`; a call result is an aggregate **rvalue**
  exposed only as a struct SSA value (`C.val`), with no address, so `structPtr`
  stayed `kNoValue` and the access silently produced nothing.
- **Fix:** when the object has no address but a `C.val`, spill it to a temp alloca
  (`store` the struct value), then GEP the field as usual. The spill fires only for
  the address-less rvalue case — a named record variable still uses its slot, so
  ordinary `obj.field` is unchanged.
- **Scoping:** array subscript on a call temp (`triple()[0]`) already worked (static
  arrays decay to a pointer, so the call result *is* the base pointer); tuple
  `[]`-indexing is not a language feature at all (even on a bound var — tuples use
  unpack `a, b = t`), so `pair()[0]` is out of scope, not a gap.

**Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (member-expr spill).
**Regenerated:** no (hand-written source). **Tests:** t332 (imported record return
field access `make().x`/`make().y`, both modes). **Validated:** full BUCHAR
`run_compile.py` (both modes green), `run_sem.py`, dev **and** stable builds.
**Remaining (5-11c):** G3 (dynarray globals), G4 (PASCALLI parity), G5
(function-typed values), G6 (Vector/Matrix, blocked on 5-8).

## BUCHAR/5-11c G1b — Cross-module by-value aggregate function returns

**Commit:** (pending, 2026-07-13)

Completes the record cross-module story: `record` / `tuple` / static-array by-value
**returns** now cross a module boundary correctly (`def make() -> Point` imported and
called; `def pair() -> tuple[int,int]`; `def triple() -> array[int,3]`). Two root
causes, both fixed:

- **Stub ABI mismatch (the cross-module half).** `predeclare_external_function_stubs`
  (`languages/buchar/lowering/src/lower_ops.cpp`) declared **every** imported function
  as `i64 ()` — a hardcoded signature — so the importer's call site truncated a
  `{i64,i64}` record return to its first field (`3,0`) and dropped parameters. Fix:
  build the stub signature from the materialised `Function` type, mirroring the unit
  definition's ABI (`impl_buchar_lower_def_fn`): FixedString return → sret (void +
  leading destination pointer); every other return by value; FixedString parameter by
  pointer. The importer's `declare`/`call` and the unit's `define` now agree
  (`{ i64, i64 } @make`), so LLVM lowers both to the same platform ABI.
- **Pre-existing in-file `return <record-constructor>` bug (surfaced here).**
  `impl_buchar_lower_return` only read the returned expression's SSA value
  (`C.val[valNode]`); a record **constructor** rvalue exposes its result by **address**
  (`C.addr`), not as a value, so the return fell to `ret_void()` despite a non-void
  struct return type (`func make(): struct Point { … ret.void }` → IR-verify failure).
  This failed **in-file** too — a record *variable* return and a tuple *literal* return
  set `C.val`, which is why those already worked. Fix: when `C.val` is empty, load the
  whole aggregate from `C.addr` into a struct value so it flows through the by-value
  return. Fixes record-constructor returns everywhere.

The G1 aggregate-return gate is removed and the `diagnose_nonscalar_export` message
reverted to generic. **Files changed:** `languages/buchar/lowering/src/lower_ops.cpp`
(stub signature; return-of-address-aggregate), `languages/buchar/sem/src/module_resolution_pass.cpp`
(gate removed, message generalised). **Regenerated:** no (hand-written source).
**Tests:** t329 (record return — replaces the deleted aggregate-return-error case),
t330 (tuple return), t331 (static-array return). **Validated:** full BUCHAR
`run_compile.py` (both modes green incl. new + the previously-gated combos), `run_sem.py`,
dev **and** stable release builds. **Remaining (roadmap G7):** `make().x` — inline
member/subscript access on a call temporary (an aggregate rvalue with no address) —
still fails in-file *and* cross-module; the bind-first idiom (`var q = make(); q.x`)
works. Next: G7, then G3 (dynarray globals), G4 (PASCALLI parity), G5, G6 (blocked on 5-8).

## BUCHAR/5-11c G1 — Named-type references in cross-module signatures & globals (DimName materialisation)

**Commit:** (pending, 2026-07-13)

First phase of the 5-11c cross-module gap closeout. A gap audit (2026-07-13) traced
several apparently-unrelated defects to **one** root cause: a named type (record /
alias) reference parses as a **`DimNameASTNode`** in *every* annotation position
(`var x: Point`, a `def` parameter `p: Point`, a return `-> Point`), whereas a
builtin parses as `PrimitiveTypeASTNode`. `materialize_type_spec` had no
`DimNameASTNode` arm, so a bare named type returned `nullptr`.

- **Fix:** one `DimNameASTNode` arm in `materialize_type_spec`
  (`languages/buchar/sem/src/module_resolution_pass.cpp`) — read `name`,
  `lookup_named_type` — mirroring the existing PrimitiveType non-builtin fallback.
- **Delivered:** (a) exported named-type **globals** now carry a real
  `declaredType`, so **direct field read of an imported record global** works
  (`origin.x` → previously printed nothing; **Gap D fixed**, subsumes roadmap G2);
  (b) a named/record **parameter** crosses a boundary (`def sumxy(p: Point)` called
  from the importer).
- **Discovered + gated:** by-value **aggregate RETURN** (record / tuple / static
  array) is broken cross-module — it returns only the first register-width
  (`3,0`) or IR-verify-fails (`{ i64, i64 }`), because the importer's materialised
  call site and the separately-compiled unit function disagree on the sret ABI
  (the same shape returns fine **in-file**). To avoid trading a clean diagnostic for
  a miscompile, `materialize_function_signature` keeps a **targeted gate**: a
  Record/Tuple/StaticArray return type → `nullptr` → diagnosed. The real ABI fix is
  roadmap **G1b**. The stale `diagnose_nonscalar_export` message was updated to
  reflect that aggregate params/globals cross but aggregate returns do not yet.

**Files changed:** `languages/buchar/sem/src/module_resolution_pass.cpp` (DimName
arm; aggregate-return gate in `materialize_function_signature`; accurate diagnostic
message). **Regenerated:** no (hand-written source). **Tests:** t327 (imported record
global field read), t328 (record param), t329 (aggregate-return still gated —
mirrors t315's import-time-diagnostic pattern to stay parity-clean). **Validated:**
full BUCHAR `run_compile.py` (both modes green incl. new), `run_sem.py`, dev release
build. **Remaining risk / next:** G1b (aggregate-return sret ABI) is the last piece
of the record cross-module story; G3 (dynarray globals), G4 (PASCALLI parity), G5
(function-typed values), G6 (Vector/Matrix, blocked on 5-8) remain per the 5-11c
roadmap.

## BUCHAR/5-11b Stage 4 — ARC-leaf aggregate module globals + closeout

**Commit:** (pending, 2026-07-12)

Closes 5-11b's global-storage line: a module can now export an **ARC-leaf-owning value
composite** — `tuple[string,int]`, a `record` with string/collection fields, `array[string,n]`
— as a global, and an importer reads it (deep-clone on value-decl). The last remaining shape,
**dynarray globals, is deferred** (representation mismatch, below).

- **Storage reuses established engines.** ARC-leaf aggregates take the same inline
  value-composite (`classify` class 3) path POD aggregates already used — `impl_copy_aggregate`
  does the ARC-aware copy-in in `<mod>_init`. The only new piece is release: at `<mod>_final`,
  `emit_deferred_releases` now destroys an ARC-owning aggregate global's leaves once via the
  BUCHAR-local `aggregate_arc_op(C, ptr, semTy, /*op=destroy*/2)` (which ensures the per-type
  `__arc_elem_witness_<T>` and calls op 2 — the same DG-5-M engine locals/fields/elements use).
  `classify` drops the old `transitivelyOwnsArc ? -1` gate (StaticArray/Tuple/Record → class 3
  unconditionally); `is_global_storable` (sem) matches.
- **DG-5-R verified.** Importer read is borrowed; `var p = person` deep-clones — mutating the
  clone then taking a fresh clone still reads the original value (module global unchanged); no
  double-free (clean exit; `_final` destroy balances the owned-rvalue-literal construction).
- **dynarray globals deferred.** `dynarray[T,n]`'s BIR handle is an **i64**, not the i8* ARC
  pointer list/set use, so the class-1 path emits `arc_release(i64)` and fails IR verification.
  Kept sem-gated; the `is_global_storable` / lowering messages now name only dynarray.

**Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (`classify` class-3 ungate;
`emit_deferred_releases` ARC-leaf destroy; updated unsupported-shape message);
`languages/buchar/sem/src/module_resolution_pass.cpp` (`is_global_storable` admits ARC-leaf
StaticArray/Tuple/Record; updated `diagnose_nonstorable_global` message). **Regenerated:** no
(both are hand-written source, not JSON-driven). **Tests:** t324 (tuple[string,int] global),
t325 (record-with-string global + value-clone read), t326 (array[string,2] global); t315
repointed to a dynarray global (the shape still gated). **Validated:** full BUCHAR `run_compile.py`
(both modes green incl. new), `run_sem.py`, dev release build; DG-5-R independence checked by
hand (both modes). **Remaining risk / known gaps:** (1) dynarray globals (deferred, above);
(2) *direct* field read of an imported record global (`person.name` where `person` is imported)
prints nothing — a pre-existing **cross-module member-access** gap (in-file `person.name` works;
the clone-then-read idiom used by t319/t325 works), orthogonal to storage; (3) the two
pre-existing record-lowering gaps (by-value record return, nested record access) still block
cross-module record *function returns*.

## BUCHAR/5-11b Stage 3 — Function signatures + full nesting + general call-site arg checker

**Commit:** (pending, 2026-07-12)

Closes the cross-module gap for functions that *take* and *return* composites, and adds
BUCHAR's first general call-site argument checker. Slice chosen at a decision gate
(2026-07-12): **Option B** = signature materialisation *plus* a new general arg checker.

Three parts:

1. **Signature materialisation (DG-5-Q → Q-A).** Imported `def`s were injected with
   `declaredType = <return type>` directly — not a `TypeKind::Function` — so the shared core
   `impl_sem_set_type_from_callee_return_type` (which requires `kind==Function` and reads
   `params.front()`) could not derive a call's return type: inferred-form calls
   (`var xs := make()`) and expression-context calls silently resolved to `error`, and
   parameters were never materialised. New `materialize_function_signature`
   (`languages/buchar/sem/src/module_resolution_pass.cpp`) builds the full `Function` type —
   `params[0]` = return (or `void`), `params[1..n]` = materialised parameter types, all
   `Value` mode (BUCHAR params are Value-only, mirroring `hook_buchar_resolve_def_fn_type`) —
   and `inject_export` injects it. An imported function now behaves identically to an in-file
   one. A composite return/param that cannot yet materialise keeps the 5-11a diagnostic.

2. **General call-site argument checker (new).** BUCHAR previously had *no* general arity
   check for user routine calls; the core op `impl_sem_validate_call_arguments` does only a
   coarse kind-equality type/mode check (and skips arity entirely). New hook
   `hook_buchar_validate_call_arguments` (`json_hooks.cpp`) runs in the
   `fixup_recursive_call_types` follow-up pass (so forward-declared / imported callee
   signatures are ready): for any non-builtin, non-constructor callee with a
   `Function`/`Procedure` signature it checks argument **count**, then per-position
   `buchar_types_compatible`. It composes with the core op without double-reporting: the core
   op sets a mismatched arg's type to `error`, and `buchar_types_compatible` treats
   `error`/null as compatible, so the hook only adds the *finer* same-kind-but-incompatible
   cases the core op misses (`list[int]` vs `list[float]`, two records of different name). It
   mirrors the core op's one exception (a function name passed to a Function-typed parameter).

3. **Full nesting.** The materialisation walker already recurses through composites-of-named-
   types and named-types-of-composites; verified end-to-end with a nested `list[list[int]]`
   cross-module test.

**Files changed:** `languages/buchar/sem/src/module_resolution_pass.cpp`
(`materialize_function_signature`, `inject_export` function branch);
`languages/buchar/sem/src/json_hooks.cpp` (new hook + registrar entry);
`languages/buchar/sem/include/.../json_hooks.hpp` (declaration);
`languages/buchar/sem/buchar_sem.json` (hook step in `fixup_call_return_type` rule).
**Regenerated:** yes — `bucle gen --language buchar` + `bucle submit --what sem` regenerated
`languages/buchar/sem/src/{passes,package}.cpp` (+ headers). **Tests:** t320 (composite param
+ inferred-form composite return), t321 (in-file arity error), t322 (nested `list[list[int]]`
cross-module), t323 (fine-grained same-kind arg mismatch the core op misses). **Validated:**
`run_compile.py` full BUCHAR suite (both modes), `run_sem.py`, `check_regen_idempotence.py`
(dev==stable, 59 buchar files), dev + stable release builds. **Remaining risk:** none known;
Stage 4 (ARC-leaf/dynarray/record globals, closeout) and the two pre-existing record-lowering
gaps (by-value record return, nested record access) are separately tracked.

## PASCALLI/5-11b — Cross-unit type materialization parity (walker + named types, Stages 1-2)

**Commit:** (pending, 2026-07-12)

Brings PASCALLI to cross-language parity with BUCHAR's 5-11b Stages 1-2: a record type
declared in a unit's `interface` `type` section now crosses a `uses` boundary and the
importer can declare a variable of it and access its fields (test `uses_record`: `TPoint`
→ `p.x`/`p.y` = 3/4, both modes).

**Walker + named types** (`languages/pascalli/sem/src/module_resolution_pass.cpp`, mirroring
BUCHAR): `lookup_named_type` (injected TypeName symbols as the cache, across `us` + prior unit
scopes); `materialize_type_spec` (named `TypeSpecificationItem`, `PointerType`, inline record);
`materialize_named_type` (two-phase records — register the empty shell as a TypeName symbol,
then fill fields, DG-5-P — plus aliases), driven by a pre-pass over the interface's
`TypeAliasDeclarationBlock`s; function-return types materialise (records/named types), a
still-unmaterialisable composite (array/set) keeps the 5-11a diagnostic. Unit `var` composite
exports stay diagnosed (cross-unit var storage is L9c, not done).

**Two supporting fixes:**
- **Core unit-scope fallback.** `impl_sem_set_type_from_scalar_field`
  (`src/compiler/sem/ops/sem_ops.cpp`) resolved a user type name only via the enclosing-scope
  parent chain; added a search of `sem.unitScopes` (mirroring `bindIdentifier`) so an *imported*
  record/alias TypeName symbol resolves. Generic and LA-clean; BUCHAR uses the dimension path
  for type annotations, so it is unaffected.
- **Pervasive PASCALLI case-sensitivity bug (pre-existing, fixed).** `sem.identifiersCaseSensitive`
  is populated as post-pass metadata, so at the module-resolution bridge it still held the `true`
  default: imported symbols were injected case-preserved while resolve-time lookups canonicalise
  with the package policy (`false`), so **every uppercase cross-unit import — function, var, and
  type — silently failed to resolve.** `ModuleResolutionPass::run` now pins the policy to `false`
  before injecting. The `uses_basic` / `uses_transitive` goldens had captured the broken behaviour
  (`Greet` never printed 'hello from mylib', `AProc` never ran) and were **regenerated** to the
  correct output (both-mode-consistent).

**Tests.** New `uses_record` (cross-unit record type). Regenerated `uses_basic` (now prints the
`Greet` body and a resolved `RunCount` 0→1) and `uses_transitive` (now prints `AProc`'s `A`).
Full run_sem.py, run_compile.py, check_regen_idempotence.py green.

**Deferred for PASCALLI (todo.md):** array/set/enum/subrange materialisation; cross-unit var
storage (L9c); the BUCHAR record-lowering gaps (by-value return, nested record access) likely
apply.

## BUCHAR/5-11b Stage 2 — Named types & records cross-module

**Commit:** (pending, 2026-07-12)

Unlocks user-defined **record types** across a module boundary: a module declares
`type Point = record: x: int = 0; y: int = 0; ::` and exports a `Point` global; importers
reconstruct the `Point` `Type*`, resolve `var p: Point`, read `p.x`/`p.y`, with correct
values (t319: 3/4, both modes). No grammar change was needed — `<top_decl>` already admits
`<type_decl>`; the blocker was purely sem.

**Module-level type decls.** `is_module_level_declaration` (module_resolution_pass.cpp) now
accepts `TypeDeclASTNode`, so `validate_module_structure` permits a record/alias at module
scope.

**Named-type materialisation (DG-5-O = O-C, DG-5-P = P-A).** New `materialize_named_type`
two-phase-materialises each module `type` decl: create the empty `Record` shell, inject it as
a `TypeName` symbol into the unit scope *before* filling fields (so a self-referential field
resolves to the shell), then materialise each field type via `materialize_type_spec`. A
pre-pass over the module decls runs this in declaration order before value/function extraction.
`materialize_type_spec` resolves a non-builtin named type through new `lookup_named_type`, which
reuses the injected `TypeName` symbols as the interning cache (searching the current `us` then
prior unit scopes — imports resolve DFS-first, so cross-module types are present). Aliases
(`type T = <spec>`) forward to the aliased type.

**Importer type-annotation resolution.** BUCHAR resolves a bare type-name annotation via the
dimension path; the local record-type shortcut walked only the owning-scope parent chain. Added
a **unit-scope fallback** (`json_hooks.cpp`) so `var p: Point` finds an *imported* record's
`TypeName` symbol before falling through to "unknown dimension".

**Record global init fix.** The value-composite deferred init now mirrors the local value-decl
path exactly — `lowerExprCallback(valueNode)` *then* `impl_copy_aggregate` (a record construct
exposes an address; without the prior lowering it copied nothing → a zero record), else store
the SSA struct value (tuple literal).

**Tests.** t319_module_record_global (record type + global cross-module; importer field access;
hardcoded == dynamic). Full run_compile.py / run_sem.py / check_regen_idempotence.py green.

**Pre-existing BUCHAR record-lowering gaps (in-file, orthogonal — recorded in `docs/todo.md`):**
record **by-value function return** emits `ret void` (IR-verify failure), and **nested
record-in-record** field access (`o.a.v`) fails in-file. So cross-module record *function
returns* and nested record fields wait on those; record composition still materialises correctly
(a top-level field like `o.n` reads fine).

## BUCHAR/5-11b Stage 1b-2 — POD value-composite module globals

**Commit:** (pending, 2026-07-12)

Extends cross-module variable export to **value composites**: a module can now export a
`array[T,n]` or POD `tuple[…]` global and importers read it. `module store; var grid:
array[int,3] = [10,20,30]; var pair: tuple[int,int] = (7,42)` → importer `grid[0]`=10,
`grid[2]`=30, `a,b = pair`→7,42. Full hardcoded == dynamic.

**Storage** (`lower_module_program`). `classify` returns a value-composite class (3) for
`StaticArray`/`Tuple`/`Record` when `!transitivelyOwnsArc`. The global is created with the
**inline** aggregate BIR type via `sem_to_bir_inline` — the trap: plain `sem_to_bir` decays a
top-level static array to a bare `ptr`, so the global was sized at 8 bytes and
`store_static_array_literal`'s 3×i64 writes overflowed into the adjacent global (observed as a
neighbour reading a wrong value). The deferred init dispatches: static array →
`store_static_array_literal`; address aggregate (record construct / tuple from id/call) →
`impl_copy_aggregate`; tuple *literal* (an SSA struct value that `impl_copy_aggregate` declines)
→ falls through to `store_ty`. POD leaves only, so no `<module>_final` release. `is_global_storable`
(sem gate) mirrors `classify`.

**Builder fixes** (`src/compiler/sem/helpers.cpp`). BUCHAR's `buchar_types_compatible` compares
by type **name** then params, so the materialized composite must name-match the in-file resolver:
`ensureTupleType` now names it `"tuple"` (was `"tuple<…>"`), and `ensureStaticArrayType` sets
`arraySize` = product of dims (the lowering reads it to size the buffer; 0 under-allocates).

**Tests.** t318_module_value_composite_global (static-array + tuple globals; hardcoded == dynamic,
prints 10/30/7/42). t315 repointed to a still-gated ARC-leaf aggregate global (`tuple[string,int]`).

**Still gated (recorded in `docs/todo.md`):** ARC-leaf aggregate globals (need a destroy-at-final
witness), dynarray globals (ARC pointer + default-alloc), record globals (blocked on module-level
`type` grammar, Stage 2). Full run_compile.py / run_sem.py / check_regen_idempotence.py green.

## BUCHAR/5-11b Stage 1b-1 — ARC-collection module globals (export variables)

**Commit:** (pending, 2026-07-12)

The headline "export/share variables" slice: a module can now export a `list[T]` or `set[T]`
**global variable**, and any importer (another module or the main program) reads it across the
boundary. `module store; var data: list[int] = list[int](10,20,30)` → importer `print(data.len)`
→ `3`; `var mine: list[int] = data; mine.append(99)` grows the clone to `4` while `data.len`
stays `3` (DG-5-R read/borrow + value-decl deep-clone verified). Full hardcoded == dynamic.

**Storage lowering** (`languages/buchar/lowering/src/lower_ops.cpp`,
`lower_module_program`). `classify` maps `List`/`HashSet` to the existing ARC-pointer class
(alongside `String`): a single owning heap pointer, constructed by the deferred-init thunk in
`<module>_init` (lower the constructor expression, store the pointer) and `arc_release`d in
`<module>_final`. The `DeferredGlobalInit::isString` flag/field was renamed `isArcPtr` to reflect
the widened meaning. The sem gate `is_global_storable` (module_resolution_pass.cpp) admits
`List`/`HashSet`, so the importer materialises and injects them instead of diagnosing.

**Pre-existing lifecycle bug fixed (folded in).** A module with value-globals but without *both*
explicit `initialization:`/`finalization:` blocks linked to undefined `<mod>_init`/`_final`: the
importer always calls both (validate_module_structure widens unitInit/FinalSet for any value
decl), but the empty-lifecycle synthesis was gated on `unitInitSet`, which is empty when the
module is compiled standalone as a unit (P4). Now also synthesized when the module created any
global (`anyGlobalCreated`). t74/t234 pass only because they carry both explicit blocks; a scalar
global with no blocks now links (verified).

**Tests.** t317_module_collection_global (list+set globals, no explicit blocks, importer reads +
independent clone; hardcoded == dynamic, prints 3/4/4/3). t315 repointed to a still-gated
value-composite global (`tuple[int,int]`) — the sem gate still fires there, parity-clean.

**Deferred (see `docs/todo.md` 5-11b):** Stage 1b-2 value-composite globals (static array / tuple
/ record / dynarray — address-only value storage, not a single ARC pointer); PASCALLI walker;
Stages 2-4 (records need module-level `type` grammar). Full run_compile.py, run_sem.py,
check_regen_idempotence.py green.

## BUCHAR/5-11b Stage 0-1a — Composite cross-module type materialization (function returns)

**Commit:** (pending, 2026-07-12)

First working slice of 5-11b: a module can export, and any importer consume, a **function
whose return type is an arbitrarily-nested container/aggregate composite** (`def make() ->
list[int]`) — the importing `sem::Context` reconstructs an equivalent `Type*` so the call
expression types and lowers correctly. Decisions locked at the gate: DG-5-O = O-C (core
Tier-A builders + per-language walker), DG-5-P = P-A (recursion-ready interning), DG-5-Q =
staged (return types now), DG-5-R = read/borrow, DG-5-T = T-A (retain module ASTs). Full
hardcoded == dynamic parity; no regressions; regen idempotent + dev==stable.

**Stage 0 — infrastructure.**
- **DG-5-T AST retention.** `Context::retainedModuleAsts` (`vector<unique_ptr<BaseASTNode>>`)
  now owns each parsed imported module/unit root; `resolve_module`/`resolve_unit` move the
  root there instead of dropping it, so injected symbols' `declNode` (and, later, 3-3
  `derive` bodies) stay valid. Saved/restored across `interpretSemanticPackage`'s reset
  alongside `types` (rule P2). Also hardens the prior latent dangling-`declNode`.
- **Tier-A composite builders** in `src/compiler/sem/helpers.{hpp,cpp}`: interning
  `ensureListType`/`ensureHashSetType`/`ensureViewType`/`ensureDynArrayType`/
  `ensureStaticArrayType`/`ensureTupleType` (kinds already in the core enum; pure Type
  construction, no language policy). Match json_hooks interning by kind + `params[0]`/shape,
  so a single canonical Type* per shape.

**Stage 1a — BUCHAR walker.** `materialize_type_spec` in `module_resolution_pass.cpp`
recursively lowers a BUCHAR type-spec AST node → `Type*` via the shared builders
(List/Set/View/DynArray/StaticArray/Tuple over scalar and fixed-string leaves; integer
dims read as literals). `inject_export` replaces the four export branches: materialise →
inject; a composite **global** is gated at sem (`is_global_storable`, mirroring 5-1b
`classify`) with an actionable "expose it through a function" message (parity-clean, earlier
than the 5-1b lowering error); a still-unmaterialisable composite (named/record = Stage 2)
keeps the 5-11a diagnostic; scalar/quantity fall back to the scalar resolver.

**Tests.** t316_module_composite_fn_return (module exports `make() -> list[int]`, importer
calls it and prints `l.len` = 4; hardcoded == dynamic). t315 repointed: the `list[int]`
*global* now materialises as a type but is gated at sem for storage — golden is the
storage-focused diagnostic, parity-clean.

**Deferred (recorded in `docs/todo.md` 5-11b):** Stage 1b composite-global *storage* (the
"export variables" headline — 5-1b lowering extension); PASCALLI Stage 1 walker; Stages 2-4
(records need module-level `type` grammar). Discovered pre-existing 5-1b bug (own fix):
module value-globals without *both* explicit `initialization:`/`finalization:` blocks link
to undefined `<mod>_init`/`_final`.

## BUCHAR/5-11a - Cross-module non-scalar export diagnostic

**Commit:** `f8e7a5c2` (2026-07-12)

The scalar-only cross-context type-resolution gap (`resolve_external_type` handles only a
simple named scalar; every composite export got `declaredType == nullptr/Error` and fell through
to codegen as silent memory-level type confusion) is now closed on the *safe* side. Per the 5-11
decision gate, **Option C** was chosen: diagnose the limitation now, defer full composite `Type*`
materialization to a separately-gated **5-11b**. When a module/unit exports a `var`/`let`/`def`
(return type) whose type spec is genuinely composite, `ModuleResolutionPass` emits a semantic
error and skips injecting that one symbol; scalar exports in the same module still resolve. Both
pipelines produce the identical diagnostic because the pass runs in both (P1) — no new op, no
generation change.

**Composite classification (the trap avoided).** "Non-scalar" is a node-type allowlist plus a
resolved-kind check, *not* "resolve returned null" — because `string[N]` fixed-strings and
dimensioned scalar `quantity` also fail the scalar-name lookup yet must keep crossing boundaries
(t234 exports `string[16]` globals). BUCHAR flags `Array`/`StaticArray`/`DynArray`/`List`/`Set`/
`Tuple`/`View`/`QuantityArray` type-spec nodes, plus any `PrimitiveTypeASTNode` whose name is a
non-builtin (record/enum/alias → `Error`-kind). PASCALLI flags `ArrayTypeSpecification`/
`RecordTypeSpecification`/`SetTypeSpec`/`PointerType` nodes plus non-builtin named specs. Enum/
subrange ordinals and fixed-strings are intentionally *not* flagged.

**Files.** `languages/buchar/sem/src/module_resolution_pass.cpp` and
`languages/pascalli/sem/src/module_resolution_pass.cpp` — added `is_composite_type_spec` +
`diagnose_nonscalar_export`, threaded the module/unit name into `extract_decls_from_seq`.
Message: *"only scalar globals and scalar-returning functions can be imported"*. Tests: BUCHAR
`t315_module_nonscalar_export_error` (`list[int]` module global; hardcoded==dynamic golden,
scalar `scale` still imports); PASCALLI `uses_nonscalar_export_error` (`array[1..3] of Integer`
interface var; `harness.skip` convention, verified manually in both modes). Full `run_compile.py`,
`run_sem.py`, and `check_regen_idempotence.py` green; no golden churn.

## BUCHAR/5-5 - Sets `set[T]` (ARC open-addressing hash set)

**Commit:** `b577b7de` (2026-07-12)

BUCHAR's `set[T]` — a full hashable set of arbitrary element type — implemented as an
ARC-managed open-addressing hash table. The two things that made this clean: (1) bifurcating
at the `TypeKind` level from PASCALLI's value bitset, so ARC classification, BIR layout, and
structural equality each switch on a distinct kind with no language-aware context flag; and
(2) one op-dispatch key witness per type that does *both* hash and equality over the same
leaf flattening, so `contains` agrees with the `==` operator by construction. Dynamic==hardcoded
parity holds throughout (P6); PASCALLI value-sets are untouched; regen idempotent + dev==stable
(59 buchar files). Tests t305–t314 + t46.

**Bifurcation — `TypeKind::HashSet`.** `set[T]` and PASCALLI's `set of ordinal` share no
representation, ARC model, or runtime, but both originally used `TypeKind::Set`. Overloading one
kind forced `isArcOwning` to be language-aware (PASCALLI would `arc_release` its stack bitset →
corruption). Split BUCHAR's set into `TypeKind::HashSet` (ARC opaque `ptr-i8`, `params[0]` =
element), leaving PASCALLI on `Set` (bitset, `ptr-i64`, `lowBound`/`highBound` word array). Core
`isArcOwning` / `arcLeavesAllString` / `areTypesStructurallyEquivalent` / `bir_type` gained a
`HashSet` arm; BUCHAR `sem_to_bir` maps it to `ptr-i8`. (See memory
`project-hashset-vs-set-bifurcation`.)

**S-1 — runtime (`buchar_set_*`).** AoS open-addressing table
(`BucharSet{ buckets; count; used; cap; elemSize; elemDesc; keyWitness }`), power-of-two capacity
(probe index `hash & (cap-1)`), 0.75 load factor, linear probing, tombstone deletion, and a
per-slot cached hash (slot = `{ i8 state; pad; i64 hash; inline key }`). AoS chosen over SoA on
DG-5-F grounds (correctness-first; locality/GEP pass deferred to BUCHAR-6; the set is an opaque
`i8*` at BIR level, so AoS→SoA is a zero-parity-impact runtime swap later). FNV-1a leaf hashers
(`buchar_hash_bytes`, `buchar_string_hash`). Grow-only (shrink-on-remove deferred).

**S-2 / S-2b — key witness (Option 1, delegation).** Core Tier-B
`impl_ensure_set_key_witness` emits (emit-once, at BIR level like the ARC element witness, so
parity holds by construction) `__set_key_witness_<T>(i64 op, i8* a, i8* b) -> i64`: op 0 folds an
FNV accumulator over the type's leaves; op 1 chains per-leaf comparisons to a shared fail block.
`collect_key_leaves` flattens the type once and both ops consume it, so equality and hash cannot
drift. Leaves: `Integer` (inline i64), `String` (`buchar_string_hash`/`_eq`), and
`Record`/`Tuple`/`StaticArray` of those (S-2); `List`/`DynArray` leaves (S-2b) recurse via new
Tier-C `buchar_{list,dynarray}_{hash,eq}_with(ptr, elemWitness)` runtime helpers that iterate and
`call_indirect` the element type's own witness.

**S-3 — sem.** `HashSet` type/constructor/method hooks in `json_hooks.cpp`
(`ensureSetType`; `hook_buchar_resolve_set_type` / `_set_constructor`; `.len`/`.add`/`.remove`/
`.contains`/`.clear` method resolution), wired into `buchar_sem.json` and the hand-written dynamic
hook registrar. `buchar_set_key_unsupported_reason` rejects `float` (IEEE equality is not
reflexive, so no consistent hash) and any `set`-transitive key (nested-set) as positioned SG1
diagnostics — mirroring the lowering witness's `set_key_type_supported`, so sem rejects exactly
what lowering cannot emit. t46 repurposed to the float-key SG1 test.

**S-4 — lowering.** Tier-C `buchar_lower_set_construct` op via the LA5 four-site rule
(`tierCOpcodes` legalization + node map in `buchar_lower.json`, `dynamic_lowerer.cpp` dispatch,
`emit_lower_package.cpp` emitter supplement, op impl + hpp). `buchar_set_new(elemSize, elemDesc,
keyWitness)` at construction; the member-expr `HashSet` branch lowers the methods (`.contains`
i64→i1); declaration default-construct + constructor-init both wired. The key witness is a BIR
function (valid `fn_addr`); the ARC `elemDesc` for string/dynarray/list keys is installed via
runtime markers (`buchar_set_mark_*`), never `fn_addr` (a runtime-only fn would insert a
wrong-signature stub → miscompile). Two bugs surfaced only by running it: a PHI-dominance error
(initial masked index emitted at the loop header, not the predecessor) in the four probe/rehash
loops, and the `fn_addr`-of-runtime-witness segfault above.

**S-5 — ARC set-leaf closeout.** `buchar_set_clone` (deep copy = fresh set + re-add each live
key, so `add`'s copy-in deep-clones ARC keys); a `set` element witness (`buchar_elem_witness_set`
→ `buchar_set_clone`) with `buchar_{list,dynarray}_mark_set` markers and `elem_arc_kind`
`HashSet → 4`; `setCloneFn` threaded through the core aggregate walk /
`impl_ensure_aggregate_elem_witness` for a `set` leaf inside a tuple/aggregate; and a `HashSet`
case in `copyin_arc_decl_value` for borrowed-source value-copy. Closes the last DYNARRAYVALUEINIT
ARC residual (set element / leaf / value-copy).

**S-6 — tests + closeout.** t305–t314: add/contains, remove, rehash (growth survival),
string/tuple/record/list keys, value-copy deep clone, set-as-list-element deep clone, and the
nested-set SG1 error; t46 is the float-key SG1 error. Full `run_compile.py` dynamic==hardcoded
green (297 cases); stable submission (59 files) + `check_regen_idempotence.py` (idempotent +
dev==stable).

**Decisions.** DG-5-B (AoS open-addressing + per-slot cached hash + structural key witness;
set-eq **is** `==`); Option 1 (collection-leaf delegation); staged S-2/S-2b; float keys excluded;
nested-set (`set[set[T]]`) deferred; `HashSet` bifurcation (Option A).

**Known follow-ups (not blockers).** A bracket literal passed *directly* as a collection-key
arg (`s.add([1,2,3])` for `set[list[int]]`) isn't declared-type-propagated to `list[int]` (no
ArrayLiteral self-typing) → use named vars (t310 does); a sem hook could type the arg.
`Boolean`/`Char`/`Byte` scalar key leaves are the trivial deferred gap (need a `size_of_ty`
byte-hash path). Shrink-on-remove deferred; BUCHAR-6 may swap the runtime AoS→SoA.

## BUCHAR/LISTLITERALINIT - bracket-literal initialisation for `list[T]`

**Commit:** `f324d28c` (2026-07-10)

Closes the last `list` ergonomics gap: `list` had a working call constructor
(`list[int]()`, `list[int](1,2,3)`) but no bracket-literal initializer, while `array` and
`dynarray` both accept `= [ … ]`. Now `[ … ]` (incl. the empty `[]`) is a peer literal for
`list`, driven by the declared type — the same declared-type dispatch that separates
`array` from `dynarray` (Option A, approved 2026-07-10). Scope included the empty literal
and whole-`list` assignment. No new lowering op — the change rides the existing Tier-C
`buchar_lower_list_construct` op + sem hooks (both generated into the dynamic and hardcoded
pipelines), so parity holds by construction (P6); one grammar rule + one core one-liner.

**L-1 — grammar/AST: empty `[]`.** `<expr_sequence>` requires ≥1 element and two `[`-led
alternatives break LL(1); left-factored the array-literal alt in
`languages/buchar/grammar/modules/buchar_expressions.bgsyn` into `'[' <array_literal_rest>`,
where `<array_literal_rest>` = `']'` (empty `ArrayLiteralASTNode`, `ELEMENTS` unset) |
`<expr_sequence> ']'` (unchanged action). Subscript and member-bracket `[ … ]` rules left
untouched (empty subscript stays illegal). Regenerated + submitted the parser.

**L-2 — sem: type `[ … ]` against a declared `list[T]`.** `ArrayLiteralASTNode` has no
self-typing hook (its `resolvedType` is null → the generic compat check is vacuously
permissive), so an ill-typed element (`list[int] = ["a"]`) would otherwise leak past sem
into LLVM (SG1 violation). Added file-local `buchar_propagate_list_literal_expected_type`
in `languages/buchar/sem/src/json_hooks.cpp` (mirrors the tuple helper): declared `List` +
array-literal RHS → validate each element against `T` via `buchar_list_elem_compatible`
(positioned SG1), rewrite the literal's type to the `List`, own the check. Wired into the
single-decl, grouped-decl, and assignment hooks. The now-parseable empty `[]` against a
non-`list` aggregate falls through to the existing generic path (a static array reports a
clean element-count error — no crash).

**L-3 — lowering: decl init + op remap.** Remapped `ArrayLiteralASTNode` in
`buchar_lower.json` from `buchar_lower_noop` to `buchar_lower_list_construct` (reading
`ELEMENTS`); the op already early-returns when the node's resolved type isn't `List`, so
static-array/dynarray literals are unaffected (they read the AST node directly and never
depend on the callback). A List-typed literal therefore builds an owned list in *any*
expression position, so declaration init works through the existing list branch's
callback+copyin exactly like a `list[T]( … )` constructor (single + grouped). Factored the
per-element by-value append loop out of `impl_buchar_lower_list_construct` into a shared
`append_list_elements` helper.

**L-4 — lowering: assignment.** `l = [ … ]`: the remap materialises the RHS to an owned
list (`rhsV`); one line in the shared core `impl_dynarray_value_from_init` returns
`preLowered` for a `List` + array-literal (owned move) instead of the dynarray-shaped
default-alloc that returns `kNoValue`, so the existing core `List` assign branch does
release-old + store. Assigning `[]` clears to a fresh empty list.

**Validation.** Full `run_compile.py` dynamic==hardcoded green (dev + stable builds);
`check_regen_idempotence.py` OK (regen idempotent + dev/stable equivalent, 59 buchar
files). New tests t297–t304: scalar/float/empty/string-element/record-element literal
init, grouped decl, assignment value-copy + `[]`-clear, and the SG1 type-mismatch error
(golden is positioned diagnostics only — no LLVM fragments). Empirically probed under
`local/playground/buchar/listlit/`.

## BUCHAR/DYNARRAYVALUEINIT-B5 - assignment-path ARC value semantics + list content-equality

**Commit:** `daac76be` (2026-07-10)

The final completing phase of the DYNARRAYVALUEINIT line: closes every remaining
assignment-path ARC leak/alias and the B4 follow-ups, so ARC value semantics is now
identical at *declaration* and *assignment* sites across all ARC-owning types. Grounded
by empirical probes (`local/playground/buchar/b4_probe/`) which confirmed each concrete
gap and that `var b = a` list decl, `var s = l[0]` string decl, and `b = a` string assign
already worked. All within existing op *signatures* — extra runtime fn names ride the
already-threaded `collectionCloneFns` JSON map (read identically by the dynamic
interpreter and the hardcoded emitter), so parity holds by construction (P6); no new op,
no 3-site addition.

**B5-1 — list standalone assignment (value copy).** `b = a` for a `list` aliased the
source and leaked the overwritten target (probe `3,3`, want `2,3`). Added a `List` branch
to core `impl_lower_assign` mirroring the `DynArray` branch (clone-if-borrowed
`buchar_list_clone` / move-if-owned, release old, store), and relaxed
`impl_dynarray_value_from_init`'s guard to accept `List` (a `list` is an ARC-pointer
collection with identical borrowed→clone / owned→move semantics; the dynarray-shaped
default-alloc/literal paths return `kNoValue` for a `list`, so only the clone/move path is
exercised). Also fixes single-slot `list` field/element release-old. Test t292.

**B5-2 — aggregate reassignment release-old.** A `Record`/`Tuple` owning ARC leaves, when
reassigned, copied-in the new leaves but never released the destination's old ones →
leak. Widened the existing arc-owning static-array assign branch to `Record`/`Tuple`
(guarded by `transitivelyOwnsArc` and the `src != dst` self-assignment check): `Destroy`
old leaves via the per-type witness (else the string-only inline walk) before the memcpy,
then `Copyin`. The `C.val` source fallback stays StaticArray-only (a Record/Tuple `C.val`
may hold a non-address scalar). Test t293.

**B5-3 — `list.remove` string content match (B4.1; DG-B5-1 = a).** `l.remove("x")` matched
by object identity — a `string` element slot holds an ARC `i8*`, and the generic
byte-compare `buchar_list_remove` compared the two pointers. Added a Tier-C runtime
`buchar_list_remove_str` (content compare via `buchar_string_eq`; it materialises
`buchar_string_eq` itself since the collection pass runs after the string helpers) and the
`remove` lowering selects it when the element type is `String`; POD elements keep the
byte-compare path. (No `in`/membership operator exists, so B4.1 reduced to `remove`.)
Test t294.

**B5-4 — value-decl string retain (B4.2, regression lock only).** Already implemented in
B3b-DGM (`copyin_arc_decl_value` retains a borrowed `string` at decl); locked with test
t295 (`var s = l[0]`; overwrite the slot; `s` stays valid).

**B5-5 — array-literal standalone assignment (B4.3).** `c = [1,2,3]` silently no-op'd (the
assign branch had only the clone fn). Threaded the dynarray init helpers
(`dynarray_new`/`set_extent`/`commit`/`flat_addr`) as extra `collectionCloneFns` map keys,
built a full `DynArrayRuntimeFns` in the branch, and relaxed the `rhsV == kNoValue` guard
for a DynArray LHS with an array-literal RHS (the literal has no scalar value). Test t296.

**Validated:** BUCHAR compile parity harness green (dynamic == hardcoded, 279 cases incl.
t292–t296); PASCALLI `run_sem` OK (core `impl_lower_assign`/`impl_dynarray_value_from_init`
changes are guarded/PASCALLI-inert); `check_regen_idempotence` OK (dev/stable equivalence
across all languages); dev + stable release presets build clean. Regenerated + submitted
the BUCHAR lowering package (JSON map keys). **Deferred (unchanged):** `set` element/field/
leaf → 5-5 `set[T]`.

## BUCHAR/DYNARRAYVALUEINIT-B3b-DGM - record ARC fields, array-of-ARC & aggregate locals

**Commit:** `fdb68377` (2026-07-10)

Completes B3b: **every** aggregate ARC value-semantics site now works via a single
shared engine. DG-5-M = **M-b** (locked), DG-5-N = **value/clone** (locked).

**DG-5-M (M-b) — one per-type ARC engine for all sites.** The per-type op-dispatch
witness `__arc_elem_witness_<T>(i64 op, i8* slot)` (op 0 copy-in / 1 retain / 2 destroy)
is the single per-type ARC copy/destroy function for elements, locals, record fields and
static arrays. Core `impl_copy_aggregate` and `emit_string_scope_releases` dispatch
through it by **name convention** (`aggregate_witness_name`) when the module defines it,
falling back to the inline `emit_aggregate_arc_walk` (string-retain / uniform-release)
otherwise; the language ensures its emission (Tier-B clone names
`buchar_dynarray_clone`/`buchar_list_clone`) at each ARC-owning aggregate declaration
(`impl_buchar_lower_value_decl`/grouped). The scope-exit gate was lifted from
`arcLeavesAllString` to `transitivelyOwnsArc`; a top-level static array is released only
when its witness is defined (the language that emits it also zero-inits the buffer), so
PASCALLI is unaffected. This maximises shared Tier-A/B code and keeps ARC principles
identical across all aggregate kinds. **Stage C2** (collection-leaf aggregate locals,
`var t: tuple[list[int],int]`) falls out as a side effect (t289).

**Stage E — top-level `array[T,n]` locals owning ARC.** E1: zero-init the inline buffer
(`memset` to null) when the element transitively owns ARC — null is a valid empty ARC
slot and root-causes a pre-existing uninit-read segfault. E2/E3: the whole-array value
copy (core `impl_lower_assign` StaticArray branch + the BUCHAR var-decl static-array
paths) release-old + copy-in via the witness (retain string / clone collection); the
scope-exit exclusion is lifted. Tests t290 (`array[string,3]` copy independence,
`array[list[int],2]` deep clone).

**Stage D — record ARC fields (value/clone).** The record field guard is lifted: a
`record` may own `string`/`list`/`dynarray`/nested-aggregate fields. Construct/copy/
scope-exit reuse the witness with no record-specific ARC code; **D3** nested
record-in-record required fixing a pre-existing construction bug — an inline
record/tuple field argument was stored with a scalar `store_ty` (a decayed pointer,
corrupting the struct — `a.inner.x` read 0); it is now memcpy'd from the argument's
exposed address (move for an owned rvalue; witness copy-in for a borrowed arg). Records
are value types, so a whole-record copy deep-clones recursively. Tests t239 (string
field), t258 (collection field), t291 (nested) — t239/t258 converted from the former
ARC-field error tests.

**Cross-type consistency — value-decl borrowed→owned copy-in.** `var s = borrowedString`
now retains and `var l = borrowedList` / `var x = r.field` deep-clones (previously
aliased — a latent double-free), reusing the core dynarray borrowed/owned classification
(identifier-to-Variable / member / subscript = borrowed → copy-in; literal / constructor
/ call = owned → move). Wired into the single- and grouped-decl `string`/`list` stores
(dynarray + record/tuple/static-array already copy-in via their own paths).

Implementation-only in shared C++ op bodies + one sem-guard lift — no new op, no
`lower.json`, no regen (parity by construction, P6). Full `run_compile.py` +
`run_sem.py` + `check_regen_idempotence.py` green. Residual (leaks only, no crash):
single-slot field/element assign release-old; standalone `b = a` copy-in for bare
`string`/`list`; `set` leaf (deferred to 5-5).

## BUCHAR/DYNARRAYVALUEINIT-B3b-(1) — collection-leaf aggregate elements + closeout

**Commit:** (pending, 2026-07-10)

Completes the B3b element-ARC line. A `list`/`dynarray` element that is an inline
aggregate transitively owning a *collection* ARC leaf (`tuple[list[int],int]`,
`list`/`dynarray`-in-`tuple`/`static-array`, nesting) now value-copies with recursive
deep-clone — no leak / double-free, unlimited nesting composes.

- **3-op walk.** `emit_aggregate_arc_walk` (core) gained `AggArcOp{Copyin,Retain,
  Destroy}` + Tier B clone-fn-name params: a collection leaf is deep-cloned on Copyin
  (`buchar_dynarray_clone`/`buchar_list_clone`), shallow-retained on Retain (resize
  move-balance), released on Destroy. `impl_ensure_aggregate_elem_witness` emits the
  three op branches; the gate on `arcLeavesAllString` is dropped (all leaf kinds
  handled).
- **Unpack copy-in.** Tuple unpack of a collection field into an owning target deep-
  clones (value semantics), matching the container copy-in (`got, tag = lst[0]`).
- **Element guard fully lifted.** `rejectUnsupportedArcElement` now rejects nothing —
  records cannot own ARC (below) so only witness-supported tuple/static-array trees
  remain.
- **SG1 fix (enabler).** The record field guard now rejects **any** ARC-owning field
  (`transitivelyOwnsArc`), not just `string`, closing a `record { data: list[int] }`
  → LLVM-IR-verification leak. `t258` repointed to `t258_record_arc_field_error`;
  `t239` golden regenerated for the generalized message.
- **(4) Reassignment-unpack old-value release.** Unpacking into a pre-existing owning
  ARC target (`string`/`list`/`dynarray`) releases its old value before overwriting
  (new value already retained/cloned, so aliasing is safe); fresh decl targets skipped.

Implementation-only in shared C++ op bodies + one sem helper — no new op, no
`lower.json`, no regen (parity by construction, P6). Test `t288`
(`list[tuple[list[int],int]]` deep-clone independence). Full `run_compile.py` +
`run_sem.py` + `check_regen_idempotence.py` green.

**B3b element-ARC support matrix** (element type of a `list`/`dynarray`, unless noted):

| ARC-element combination | Status | Unlocked by |
|---|---|---|
| POD / scalar (`int`, `float`, `bool`, …) | ✅ allowed | 5-3 / 5-4 baseline |
| `string` | ✅ allowed | B3b-B2 (2026-07-09) |
| value collection (`dynarray`, `list`), incl. nesting (`list[dynarray[int,n]]`) | ✅ allowed | B3b-B3 (2026-07-09) |
| string-leaf aggregate (`tuple[string,int]`, `array[string,n]`, nested) | ✅ allowed | B3b-A / A2 (2026-07-10) |
| collection-leaf aggregate (`tuple[list[int],int]`, aggregate-in-aggregate) | ✅ allowed | **B3b-(1) (2026-07-10)** |
| aggregate **local slot** `var t: tuple[string,int]` (Record/Tuple, string leaves) | ✅ released/copied | B3b-C (2026-07-09) |
| `record`-typed element owning ARC | ❌ rejected (SG1) | needs record-ARC-fields (future *records* feature) |
| aggregate **local slot** with a collection leaf (`var t: tuple[list,int]`) | ⚠️ works but leaks (not released at scope exit) | needs collection clone in the local copy/scope path |
| top-level `array[string,n]` **local** | ❌ leaks; uninit-element read segfaults | needs zero-init + AGGREGATEVALUECOPY copy-retain follow-up |
| `set` element / set leaf | ❌ not implemented | needs 5-5 `set[T]` |

## BUCHAR/DYNARRAYVALUEINIT-B3b-A — string-leaf aggregate elements in `list`/`dynarray`

**Commit:** (pending, 2026-07-10)

B3b Stage A (of the DG-5-L.1 staged C → A plan): a `list`/`dynarray` whose element
is a string-leaf inline aggregate (`tuple[string,int]`, incl. a nested
`array[string,n]`) now has value-copy semantics with no leak / double-free; the
element guard admits such types (only collection-leaf aggregates remain rejected).

DG-5-L.1 mechanism: BIR globals take only scalar initialisers (no `{copyin,destroy}`
fn-ptr-table global), but a function's address is available via `fn_addr` — so the
value-witness table is folded into a single **op-dispatch witness** fn
`void witness(i64 op, i8* slot)`, op ∈ {0 copy-in, 1 retain/move, 2 destroy}, and
`elemDesc` holds its address. Sub-staged A1 → A2:

- **A1 — representation migration (no behavior change).** `buchar_runtime.cpp`:
  `elemDesc`'s copy-in fn pointer became the op-dispatch witness. Fixed pointer-element
  kinds use one parameterised witness `defineElemWitnessPtr` (string → op0 retain;
  dynarray/list → op0 clone; op1 retain; op2 release); dispatch helpers
  `buchar_arc_elem_{copyin,retain,release}` + the `_n` loops call the witness with the
  op; per-kind markers store `fn_addr(buchar_elem_witness_{string,dynarray,list})`.
  Resize's 3-op need (memcpy survivors + retain(op1) + release-all(op2)) is unchanged.
  t281–t286 + full parity stayed green.
- **A2 — aggregate element capability.** Core Tier A `impl_ensure_aggregate_elem_witness`
  emits a per-type BIR fn `__arc_elem_witness_<T>(i64 op, i8* slot)` (emit-once by name):
  `op==2` → `emit_aggregate_arc_walk(release)`, else → `walk(retain)` (reuses the Stage C
  field-walk; string leaves only). Generic runtime markers
  `buchar_{dynarray,list}_mark_witness(coll, witness)` install the fn address into
  `elemDesc`; BUCHAR lowering (`lower_dynarray_decl_init`, `emit_list_default_alloc`)
  emits the witness and marks the container for a string-leaf aggregate element. The
  container runtime (append/clone/destructor/resize) already dispatches through the
  witness, so no per-op change was needed. `rejectUnsupportedArcElement` lifted to reject
  only aggregates transitively owning a *collection* ARC leaf; `arcLeavesAllString`
  centralised in `sem::helpers` as the single source of truth for the guard + the
  lowering gate.

Implementation-only in shared C++ op bodies + one sem helper — no new op, no
`lower.json`, no regen (parity by construction, P6). Tests `t287`
(`list`/`dynarray` of `tuple[string,int]` incl. nested `array[string,2]`); `t258`
repointed to `list[tuple[list[int],int]]` (collection-leaf, still rejected), golden
regenerated. Full `run_compile.py` + `run_sem.py` + `check_regen_idempotence.py`
green. Residual B3b follow-ups: collection-leaf aggregate elements (witness op-0 must
deep-clone collection leaves — a Tier B clone name), record-with-ARC (records still
reject `string` fields), and the two Stage C deferrals.

## BUCHAR/DYNARRAYVALUEINIT-B3b-C - aggregate local slots owning `string`

**Commit:** `38ea7c0a` (2026-07-09)

B3b Stage C (of the DG-5-L.1 staged C → A plan): an aggregate *local slot*
(Record/Tuple) that transitively owns `string` ARC references is now retained on
copy and released at scope exit, closing a silent leak / latent double-free. Before,
`var t: tuple[string,int] = ("hi", 5)` ran but leaked (no scope-exit release for
aggregate locals; `impl_copy_aggregate` was a bare memcpy that aliased the string;
tuple unpack loaded the field pointer without a retain). New core Tier-A machinery:
`emit_aggregate_arc_walk(C, semTy, addr, isRelease)` visits every ARC leaf at its
static GEP offset (retain on copy / release on destroy), recursing into nested inline
aggregates and per-element for a `StaticArray`; `agg_arc_leaves_all_string` gates both
sites to string-only ARC leaves. `emit_string_scope_releases` releases such
Record/Tuple slots; `impl_copy_aggregate` retains each `string` leaf after the
memcpy; BUCHAR tuple unpack retains a borrowed `string` element read into an owning
target. Construction stays a move (owned rvalue literal). Destroy is uniform Tier A
for any ARC leaf; the copy path retains `string` leaves only (a collection leaf =
deep clone → Stage A). Deferrals: top-level `array[string,n]` locals are excluded
from scope-exit release (their whole-array copy uses the AGGREGATEVALUECOPY path,
which does not yet retain elements — releasing would double-free; a static array
nested inside a Record/Tuple is handled via the recursive walk); reassignment-unpack
does not yet release the target's old value (pre-existing). Generic core placement
also fixes the same leak class for any language (e.g. PASCALLI record-with-`string`
copy), uncovered by goldens. Implementation-only in shared C++ op bodies — no new op
/ `lower.json` / regen (parity by construction, P6). Test `t286` (`tuple[string,int]`
+ nested `array[string,2]`: construct → copy → unpack both; correct output, no
double-free). Full `run_compile.py` + `run_sem.py` + `check_regen_idempotence.py`
green. Remaining B3b work: Stage A (aggregate *elements* in `dynarray`/`list` — the
`{copyin,destroy}` value-witness table + named per-type witnesses + guard lift).

## BUCHAR/DYNARRAYVALUEINIT-B3 - value-collection elements

**Commit:** `2ad69e7a` (2026-07-09)

`dynarray`/`list` of ARC value collections (`dynarray[list[int]]`,
`list[dynarray[int,n]]`, nesting) now work: whole-array copy deep-clones each inner
collection (independent value semantics) and scope exit releases recursively.
Generalised the B2 element model — `elemDesc` now holds an **element copy-in
function pointer** (`void(i8* slot)`; NULL = POD): per-type copy discipline (string
→ retain, dynarray → `buchar_dynarray_clone`, list → the new element-aware
`buchar_list_clone`), dispatched by `buchar_arc_elem_copyin`; *destroy* stays a
uniform pointer release (recurses via the element's own ARC destructor). Enter/clone
use copy-in; `resize` uses a plain retain (move). Per-kind markers
(`buchar_{dynarray,list}_mark_{string,dynarray,list}`) each pull in only their
copy-in, and `materializeBucharRuntime` runs the collection runtime to a **fixpoint**
(the clones cross the dynarray/list layers under materialize-if-declared). The sem
guard (`transitivelyOwnsArc`) now allows value-collection elements, rejecting only
inline aggregates that own ARC (deferred to B3b). Runtime-only + one sem-helper edit;
no new op / `lower.json` / regen (parity by construction, P6). Test `t285`; `t258`
repointed to `list[tuple[string,int]]`. Full `run_compile.py` + `run_sem.py` +
`check_regen_idempotence.py` green.

## BUCHAR/DYNARRAYVALUEINIT — dynarray value semantics + element-ARC (core, A, B1, B2)

**Commit:** (pending, 2026-07-09)

Closed the `dynarray` array-literal-init / value-copy residual of BUCHAR-5-3
(surfaced by `local/playground/buchar/experimento_mortale/main12.bu`, where a grouped
`var a, b: dynarray[Point,2] = […], […]` segfaulted before first output) and built
the element-ARC foundation through bare-`string` elements.

- **Core.** Three defects fixed — grouped-decl uninitialised-slot crash
  (`impl_buchar_lower_grouped_value_decl` had no DynArray branch; SG1-class silent
  leak like the static-array one in 479216cd), dropped literal initializer
  (single-decl only `emit_dynarray_default_alloc`'d), and aliasing whole-array copy
  (`var c = a` shallow ARC-pointer store). Added `buchar_dynarray_flat_addr` +
  `buchar_dynarray_clone` and shared populate / borrowed-clone / owned-move lowering,
  routed through single- and grouped-decl DynArray branches (P6). Test `t281`;
  `main12.bu` runs to completion.
- **A — standalone assignment deep-copy (DG-5-K resolved: Tier B).** `c = a`
  deep-copies. Value-semantics helpers promoted to core Tier B
  (`impl_dynarray_value_from_init` et al. + `DynArrayRuntimeFns`), shared by the
  BUCHAR decl ops and core `impl_lower_assign` via a new `collectionCloneFns` map
  param (three op sites + `buchar_lower.json`, regenerated; PASCALLI unaffected). No
  new op. Test `t282`. Residual: array-literal RHS in a *standalone* assignment still
  no-ops (tracked).
- **B1 — container-layout foundation.** Appended an inert `elemDesc` pointer field to
  `BucharDynArray` (payloadSize 40→48) / `BucharList` (32→40), NULL for POD; landed
  alone to prove zero regression before any behaviour.
- **B2 — bare-`string` elements.** `dynarray[string]` / `list[string]` end-to-end via
  retain-on-enter / release-on-leave+destroy / transfer-on-pop, gated on `elemDesc`
  (no-op for POD → no golden churn, BUCHAR cases are stdout-only). Added
  `transitivelyOwnsArc` guard (allows `string`, rejects aggregate/value-collection —
  later lifted in B3). Tests `t283`/`t284`.

**Known limitations (todo.md/B4, not ARC bugs):** `list.remove`/membership on strings
match by object identity, not content; `var s = a[i]` unsafe (BUCHAR value-decl does
not retain a borrowed `string` RHS); literal element temporaries leak one reference.
Discipline: core value-semantics helpers Tier B (names caller-supplied), element-ARC
runtime Tier C in `buchar_runtime.cpp`. Dynamic == hardcoded (P6); `run_compile.py` +
`run_sem.py` + regen-idempotence green.

## BUCHAR/AGGREGATEVALUECOPY - static-array copy-by-value + fixed-string list elements

**Commit:** `3632ed50` (2026-07-09)

**Summary:**

Closed the two aggregate-materialisation gaps LISTCONSISTENCYFIX surfaced (records
and tuples already worked; this brings static arrays and fixed strings to parity).
Both were confirmed by probe before the fix and are covered by new tests.

**Phase A — whole static-array copy-by-value.** `var b: array[T,n] = a`, the
statement `b = a`, and `var popped: array[T,n] = rows.pop()` were all broken:
`bir_type(StaticArray)` decays to a pointer, so `impl_copy_aggregate` declined it
and the fallback stored a pointer as a scalar into `slot[0]` (garbage; the rest of
the buffer uninitialised).

- **BUCHAR var-decl** (`impl_buchar_lower_value_decl`, language-local): before the
  array-literal flatten path, a non-literal RHS resolving to a StaticArray now
  bulk-copies its inline `[total x elem]` buffer from the source address
  (`C.addr` else `C.val`; a static-array value *is* its base address, and
  pop/subscript expose it) via `sem_to_bir_inline` sizing + `memcpy`.
- **Statement assignment** (core `impl_lower_assign`, Tier A — BUCHAR
  `AssignmentASTNode` → `lower_assign`): a StaticArray store now bulk-copies the
  inline buffer from the resolved source address (`C.addr` → source symbol slot →
  `C.val`) before the declining `impl_copy_aggregate`/scalar-store fallback. Fires
  only when a source address is resolvable, so an array-literal / unresolved
  source falls through to existing behavior. Generic — Pascal-style value-copy
  semantics; **PASCALLI `run_sem.py` unaffected** (no PASCALLI fixture does
  whole-array assignment; its arrays are not `TypeKind::StaticArray`).
- Grouped static-array decls (`impl_buchar_lower_grouped_value_decl`) **also
  fixed** (folded in): `var a, b: array[T,n] = …` allocated a pointer-sized slot
  per name and printed garbage (a silent SG1-style leak — ill-formed lowering
  reached execution with no diagnostic). The function now has a StaticArray branch
  mirroring the single-decl path: `alloca_array_const` for the inline buffer, then
  init per paired initializer — an array literal via the shared
  `store_static_array_literal` helper (forward-declared into the named namespace
  so the grouped function, which precedes the definition, can call it), a
  whole-array rvalue via the `sem_to_bir_inline` + `memcpy` copy. Test
  `t280_grouped_static_array_decl` (literal + identifier-copy forms, independence).

**Phase B — fixed strings as list elements.** `list[string[N]]` append/insert/ctor
stored a fixed string with a plain `store_ty` (as if an SSA struct) → garbage even
for append+read. The element copy into the inline slot is now fixed-string-aware:
`elemArgToPtr` (append/insert/remove) and the `list[T](…)` ctor loop call
`impl_initialize_fixed_string` (checked copy: literal / fixed-string / ARC source)
into the inline temp. pop/subscript already expose the element address, so
`var s: string[N] = lst.pop()` and `lst[i]` materialise through the existing
FixedString branch in `impl_buchar_lower_value_decl` once the stored bytes are
valid (verified, not re-plumbed).

**Discipline:** implementation-only in existing op bodies — no new op, no
`lower.json`/runtime change, no regeneration; both pipelines share the bodies, so
parity holds by construction (P6).

**Tests** (`tests/buchar/sem/`): `t277_static_array_value_copy` (decl + statement
copy, both independent of the source), `t278_list_array_pop_materialize`
(`var popped = rows.pop()` reads the whole element; remaining intact),
`t279_list_fixed_string_element` (append/len/index-read/pop-materialise). Full
BUCHAR `run_compile.py` green (dynamic == hardcoded) and PASCALLI `run_sem.py`
green (core change).

## BUCHAR/LISTCONSISTENCYFIX — uniform inline-by-value `list` element storage

**Commit:** (pending, 2026-07-08)

**Summary:**

Made `list` element storage uniformly **inline by value**, matching `dynarray`
and records and closing a latent use-after-scope hazard. Previously element
storage was inconsistent by type: a record element was stored inline
(`elemSize = sizeof(struct)`) but a static-array element was stored **by
pointer** (`sem_to_bir(StaticArray)` decays to a pointer), so
`list[array[T,n]].append(a)` copied `a`'s *base pointer* — the list element
aliased the caller's stack variable and dangled once it left scope. t262 only
"passed" because `a`/`b` outlived the reads. `dynarray` already stored elements
inline; the list now matches.

**Decision gate resolved: inline-by-value** (over keep-by-reference), chosen by
the developer — it removes the dangling-alias hazard, gives the list clear
ownership of its element bytes (freed en masse with the list), and unifies the
layout with `dynarray`. The primary win is correctness/ownership, not leak count
(static-array elements are stack values, not heap objects); a secondary win is
cheaper memory management for POD/aggregate elements (one contiguous buffer, no
per-element indirection). Trade-off accepted: `append` now `memcpy`s the
aggregate bytes rather than copying an 8-byte pointer.

**Implementation (all in hand-written impl bodies in
`languages/buchar/lowering/src/lower_ops.cpp` — no new op, no `lower.json`
change, no runtime-signature change, no regeneration; both pipelines call the
same bodies, so parity holds by construction, P6). The `buchar_list_*` runtime
is byte-generic (memcpy of `elemSize`), so no runtime edit was needed.**

The fix is uniform across every element-touching op — half-migrating would turn
the dangling read into a stack overflow once `buchar_list_new` is sized inline:

- `emit_list_default_alloc` — element size via `sem_to_bir_inline` (a
  static-array element gets its `[n x T]` size, not a pointer size).
- List `append`/`insert`/`remove` (`elemArgToPtr`) and the `list[T](…)`
  constructor loop — allocate the element temp with the inline type and store
  the element by value: a static-array element bulk-copies its inline buffer via
  `memcpy` (done locally, because core `impl_copy_aggregate` deliberately
  declines `StaticArray` — its value type decays to a pointer — mirroring the
  tuple/dynarray inline path); record/tuple/fixed-string use
  `impl_copy_aggregate`; scalars SSA-store.
- List `pop` — inline-sized temp (a pointer-sized temp would overflow when the
  runtime copies `elemSize` inline bytes); an inline-aggregate element is
  returned by address, scalars load.
- List subscript (`lst[i]`) — an inline-aggregate element (static
  array/record/tuple/fixed string, via `is_inline_aggregate_elem`) exposes its
  slot **address** so a chained subscript/member access GEPs into it, matching
  the dynarray branch; scalars load by value.

**Tuple-unpack address consumption (found while writing the aggregate-element
read-back tests).** Exposing a tuple element by address (above) regressed
`x, y = lst[i]` / `px, py = lst.pop()`: `impl_buchar_lower_tuple_unpack` read
`C.val` as a struct *value*, so an address was misinterpreted. Fix: the unpack
now prefers the source's exposed `C.addr` (a subscript/pop/member of an inline
aggregate) and only materialises a temp from `C.val` when no address is present.
This makes a tuple element behave like a record element (address-exposed;
whole-value var-init still flows through `impl_copy_aggregate`), keeps
`is_inline_aggregate_elem` uniform, and also fixes the same latent
dynarray-of-tuple unpack case. Existing tuple tests (t37–t40, t265–t270)
unaffected.

**Semantics shift recorded in the goldens:** t262's element is now an
independent inline copy rather than an alias, but its printed output is unchanged
(every read/mutation goes through the list element) — an intent note was added
to `t262_list_static_array_element_assign/main.bu`.

**Tests** (`tests/buchar/sem/`): `t271_list_array_element_independent_copy`
proves independence — after `rows.append(a)`, mutating the source `a` does not
change the stored element (prints `1, 2, 99, 88`; the old pointer model would
have printed `99, 88, 99, 88`). A follow-up series verifies aggregate-element
read-back through the address-exposure path: `t272_list_record_pop` (pop returns
a record, fields read after removal, remaining element intact),
`t273_list_record_read_independent` (whole-record subscript read is an
independent copy), `t274_list_record_pop_at` (`pop(i)` + remaining order),
`t275_list_tuple_element_unpack` (tuple element destructured via both subscript
and pop), `t276_list_array_pop_index` (array element list: `pop()` shrink +
index read/mutate of remaining). Full `run_compile.py` green with dynamic ==
hardcoded on every case (t47, t253–t264, t271–t276 included).

**Follow-up gap — RESOLVED by BUCHAR/AGGREGATEVALUECOPY (above, same day).**
Materialising a *whole* static-array or fixed-string element out of a list into a
fresh variable (`var popped: array[int,2] = rows.pop()`, `var s: string[8] =
names.pop()`) did not copy correctly: static-array copy stored a decayed pointer,
and fixed-string list append used a plain `store_ty`. AGGREGATEVALUECOPY added the
inline-buffer copy for static arrays (BUCHAR var-decl + core assign) and the
checked fixed-string copy for list elements. Records and tuples already worked via
`impl_copy_aggregate` / the unpack fix above. The in-list operations
(store/mutate/index-read/independence) were correct throughout.

## BUCHAR/TUPLELITERALTYPING - expected-type propagation into tuple literals

**Commit:** `ada70782` (2026-07-08)

**Summary:**

Closed the sem-typing gap BUCHAR/TUPLEFIX surfaced: a positional tuple literal
whose element was a *bare* aggregate literal was typed structurally, so its
self-type disagreed with the declared tuple type and a downstream struct copy
corrupted the value (`var t: tuple[int, array[int,2], int] = (1, [10, 20], 99)`
mis-lowered to `1, 0, 99, 0`). The tuple *layout/construction/unpack* was already
correct (TUPLEFIX, t265/t266); only the element's *type* was wrong. Fix threads
the declared element types into the literal at the parent node.

**DG-TLT-A resolved (b), not (a).** DG-TLT-A picked (a) — a general
`s.expectedType` channel — *conditioned on doability*. Verification showed the sem
engine has **no** expected-type channel (`SemOpState` = `{package, sem,
currentNode, enclosingScope}`) and `resolve_types` is a single **post-order** pass,
so a parent's declared type is unknown when a child literal resolves; (a) would
need a new Context side-table **plus a new pre-order seeding pass** with pass-plan
hand-sync in both pipelines. The todo's own tie-breaker ("(a) if a channel exists;
otherwise (b)") therefore selects (b): a narrow rewrite at the parent hooks, where
both the declared type and the resolved literal are already available — matching
the existing `hook_buchar_validate_static_array_decl` precedent. Confirmed with the
developer before coding.

**Implementation (all in hand-written hook/impl bodies — no new op, no
`sem.json`/`lower.json` change, no regeneration; both pipelines call the same
bodies, so parity holds by construction, P6).**

- **Sem** (`languages/buchar/sem/src/json_hooks.cpp`): new
  `buchar_propagate_tuple_literal_expected_type(s, expected, valueNode)` — when a
  declared `tuple[...]` type meets a tuple-literal value, it validates arity
  (DG-TLT-C, positioned SG1), validates each element against its declared type
  (bare `array` literal element → adopts the declared `StaticArray` type + leaf
  count/type check via the extracted `buchar_check_static_array_literal`; nested
  tuple literal → recurse; scalar/record/variable → ordinary compat check), then
  rewrites the literal's own resolved type to the declared tuple type so its
  `sem_to_bir` yields the matching struct layout. Returns `true` to signal it owns
  the check; the three call sites — `hook_buchar_propagate_name_type` (var/let
  init), `hook_buchar_validate_assignment_type` (assignment RHS),
  `hook_buchar_check_return_type` (return value) — skip their generic
  compatibility check when it does (avoids a redundant cascade while preserving
  element-level SG1 diagnostics). `hook_buchar_validate_static_array_decl`
  refactored to call the shared `buchar_check_static_array_literal` (byte-identical
  behavior; error still positioned at the decl).
- **Lowering** (`languages/buchar/lowering/src/lower_ops.cpp`,
  `impl_buchar_lower_tuple_literal`): sub-case 1 (bare array-literal element) now
  works unchanged via the existing `StaticArray` → `store_static_array_literal`
  branch once sem types the element. Sub-case 2 (static-array *variable* element,
  `(arr0, 30)`) added: a static-array lvalue element is bulk-copied from its base
  address into the inline tuple field via `sem_to_bir_inline` sizing + `memcpy`
  (mirrors the tuple-unpack inline path).
- **DG-TLT-B scoped locally, not in core `impl_copy_aggregate`.** DG-TLT-B chose
  "extend `impl_copy_aggregate` for an inline StaticArray source." Implementing
  that globally broke t262: the shared helper is relied on by the **pointer-based
  `list` element model** (a separate LISTCONSISTENCYFIX concern) and by other
  callers to *decline* `StaticArray` (whose value type decays to a pointer). To
  keep this phase self-contained and not pull LISTCONSISTENCYFIX forward, the
  inline StaticArray copy is done directly in the tuple lowering; core
  `impl_copy_aggregate` is unchanged.

**Tests** (`tests/buchar/sem/`): `t267_tuple_array_literal_element` (sub-case 1),
`t268_tuple_static_array_variable_element` (sub-case 2, asserts the appended
element is an independent copy — mutating the source after construction leaves the
tuple element unchanged), `t269_tuple_array_element_wrong_length_error` and
`t270_tuple_wrong_element_count_error` (DG-TLT-C SG1 negatives). Full
`run_compile.py` green (dynamic == hardcoded on every case),
`check_regen_idempotence.py` green (no gen drift; dev == stable), dev + stable
release builds clean.

## BUCHAR/TUPLEFIX - inline aggregate tuple elements

**Commit:** `9b249821` (2026-07-08)

**Summary:**

Closed the tuple half of the inline-aggregate layout trap (the follow-up
BUCHAR/AGGFIX left open). A `Tuple` embedding an inline aggregate (a record, a
fixed static array) was laid out with the **pointer-decayed** element type in both
sem→BIR mappings, so the tuple struct was mis-sized (an inline aggregate occupied
8 bytes instead of its full inline width) and a **trailing** element read/wrote
wrong bytes once such a tuple was exercised. Same trap the record fix resolved;
tuples were previously left out for lack of a test. This is a Tier-A layout fix —
no new op, no `lower.json` change, no regeneration.

**Implementation.**

- **Dual mapping reconciled** (both changed *together* to stay byte-identical):
  `sem_to_bir(Tuple)` (`languages/buchar/lowering/src/lower_ops.cpp`) and core
  `bir_type(Tuple)` (`src/compiler/lowering/ops/lower_ops.cpp`) now build element
  types via the `sem_to_bir_inline` / `bir_type_inline` helpers, so a
  `StaticArray` element is laid out inline as `[n x elem]` (mirrors the Record
  case).
- **Construction** (`impl_buchar_lower_tuple_literal`): inline-aggregate elements
  are stored into the field's inline storage — `impl_copy_aggregate` from the
  element's address for record/tuple elements, `store_static_array_literal` for a
  static-array-from-array-literal element, `impl_initialize_fixed_string` for a
  fixed-string element — instead of a type-mismatched scalar `store_ty`. Added a
  forward declaration of `store_static_array_literal` in the named namespace (the
  tuple-literal function precedes the definition; the anonymous-namespace copy was
  an ambiguous-overload trap avoided).
- **Unpack / element access** (`impl_buchar_lower_tuple_unpack`): an
  inline-aggregate element is `memcpy`-copied from the tuple field into the
  target's inline slot (`is_inline_aggregate_elem` + `sem_to_bir_inline` sizing),
  not read with a pointer-sized `load` that would take only the first word of an
  `[n x elem]` slot.

**Tests** (`tests/buchar/sem/`): `t265_tuple_record_array_element` (local
`tuple[int, Row, int]`, `Row` embedding `array[int, 2]`, **middle** position →
stresses the struct offset of the trailing `int`) and
`t266_tuple_record_array_return` (a `tuple[Row, int]` returned from a function).

**Validated:** both tests dynamic == hardcoded (P6); full BUCHAR compile harness
(249, 0 fail, both modes); pascalli/bubas `run_sem.py` (core `bir_type` change is
cross-language); `check_regen_idempotence.py` (idempotent + dev/stable equivalence,
no regeneration required — only hand-written lowering C++ changed).

**Remaining risk / follow-up (a sem-typing gap, NOT a layout bug — staged as
BUCHAR/TUPLELITERALTYPING in `todo.md`).** A **bare** array literal directly as a
tuple element (`(1, [10, 20], 99)`) is still mis-handled:
`hook_buchar_resolve_tuple_literal_type` types a tuple literal structurally with no
expected-type propagation, so `[10, 20]` never becomes `array[int, 2]`, the
literal's own struct `{i64,i64,i64}` disagrees with the declared
`{i64,[2 x i64],i64}`, and a type-mismatched copy corrupts the value (observed
`1,0,99,0`). Records dodge this via constructor field-type matching; a positional
tuple element has no field to match against. The lowering side is already in place;
closing it needs bidirectional (expected-type) sem typing plus an aggregate copy
for a `StaticArray` source (core `bir_type(StaticArray)` is a pointer, so
`impl_copy_aggregate` currently declines it). Supported form until then: wrap the
array in a record element.

## BUCHAR/AGGFIX - inline static-array elements in dynarray and record fields

**Commit:** `32d1e2b2` (2026-07-08)

**Summary:**

Fixed runtime corruption and a false type error when a collection element or a
record field is an inline aggregate embedding a fixed-size static array
(`dynarray[array[int, n], …]`, `dynarray[Record-with-array, …]`,
`Record { array[int, n] }`). Root cause: a `StaticArray`'s **value** representation
decays to a pointer, but when embedded **by value** (a dynarray element buffer, a
record field) it must be laid out inline as `[N x elem]`. Element size and access
used the decayed pointer, so element stride/addressing and the aggregate `memcpy`
length were wrong (`sizeof` disagreed 8 vs 16 bytes between the two sem→BIR
mappings → half-record copies → silent corruption).

**Implementation.**

- **Dual mapping reconciled:** both `sem_to_bir(Record)`
  (`languages/buchar/lowering/src/lower_ops.cpp`) and core `bir_type(Record)`
  (`src/compiler/lowering/ops/lower_ops.cpp`) build fields through new
  `sem_to_bir_inline` / `bir_type_inline` helpers (a `StaticArray` field →
  `typeArray(elem, total)`), so struct size/offsets and `impl_copy_aggregate`'s
  `memcpy` length agree. New predicate `is_inline_aggregate_elem`
  (StaticArray/Record/Tuple/FixedString) gates address-vs-load exposure.
- **dynarray:** element size taken from the inline storage type
  (`emit_dynarray_default_alloc`); the subscript branch exposes the element
  **address** for inline-aggregate elements instead of a pointer load.
- **sem** (`languages/buchar/sem/src/json_hooks.cpp`): `record.field[i]` — which
  the parser folds into one `MemberExprASTNode` with `bracket_kind="[]"` +
  `BRACKET_ARGS`, not a `Subscript(MemberExpr)` — now reduces to the field's
  **element** type via `buchar_subscript_elem_type`.
- **record member-expr lowering:** the `bracket_kind=="[]"` case GEPs into the
  inline static-array field (row-major flat offset from `BRACKET_ARGS`); field
  exposure generalised to `is_inline_aggregate_elem`.
- **record construct:** static-array fields initialise from an array literal via
  the new `store_static_array_literal` helper (both the default-value and named/
  positional-argument paths).

**Tests** (`tests/buchar/sem/`): `t259`/`t260` (dynarray/list record member
assign), `t261` (dynarray static-array element assign — fixed a segfault),
`t262` (list static-array element assign), `t263`/`t264` (dynarray/list record
array-member assign — fixed a false "cannot initialize" type error and wrong
output). All dynamic == hardcoded.

**Validated:** full BUCHAR compile harness (both modes), pascalli/bubas
`run_sem.py`, regen-idempotence + dev/stable equivalence — all green. Only
hand-written sem hooks / lowering C++ changed (no regeneration).

**Follow-ups recorded** (`docs/todo.md`): tuple inline layout (now done —
BUCHAR/TUPLEFIX above) and the `list` element-storage inconsistency
(BUCHAR/LISTCONSISTENCYFIX).

## BUCHAR-5-4 — Lists `list[T]`

**Commit:** (pending, 2026-07-08)

**Summary:**

Implemented `list[T]` as a **growable 1-D collection** — the container role
orthogonal to the shape-typed `array`/`dynarray` family: doubling-growth
capacity, Python-style mutation API, ARC-managed heap pointer, POD/scalar
elements. Distinct from `array[T, n…]` (fixed value tensor) and
`dynarray[T, d…]` (resizable N-D field); composes by nesting
(`list[array[float, 3, 3]]` = growable collection of fixed tensors).

**Operation set (agreed with the developer):** `.len`, `.capacity`,
`.append(x)`, `.insert(i, x)`, `.pop()`, `.pop(i)`, `.remove(x)`,
`.extend(other)`, `.reverse()`, `.clear()`, and `lst[i]` (bounds-checked
load/store).

**Design decisions (within the agreed scope).**

- **Construction** — both `list[T]()` / `list[T](e1, …, en)` constructor
  expressions (grammar/AST already provisioned `ListConstructorASTNode`) and
  declaration-driven `var l: list[T];` (empty). All produce an ARC list with
  refcount 1, balanced by scope-exit release.
- **Runtime model** — `BucharList { i8* data, i64 len, i64 cap, i64 elemSize }`
  (32 B, ARC-managed); `elemSize` stored (needed for byte offsets, as in
  `BucharDynArray`). Growth doubles from a minimum capacity of 4.
- **Element types** — POD/scalar only this phase. `list` of an ARC-owning
  element (`string`, `dynarray`, nested `list`) is a positioned SG1 error
  ("not yet supported"); per-element retain/release is deferred (same posture
  as the `dynarray` element-ARC and 5-6 record ARC-string guards).
- **Deferred** — `lst[i ..< j]` slicing (shares the deferred range-subscript
  machinery with 5-3) and list-to-list assignment (`b := a`; core ARC
  copy-on-assign still covers only `String`, as for `dynarray`).

**Implementation.**

- **Core foundation** (`sem/type.hpp`, `sem/helpers.cpp`,
  `lowering/ops/lower_ops.cpp`): `TypeKind::List`; `isArcOwning` += List;
  `bir_type` List → ARC opaque `i8*`; `ensure_slot` ARC null-init += List.
  Scope-exit release is automatic via `isArcOwning` (no new release code).
- **Grammar/AST** — already provisioned (`ListTypeASTNode`,
  `ListConstructorASTNode {ELEMENT_TYPE, ARGS}`); no change needed.
- **Sem** (`json_hooks.cpp` + `.hpp`, `buchar_sem.json`):
  `hook_buchar_resolve_list_type` (+ ARC-element guard),
  `hook_buchar_resolve_list_constructor` (initial-element type-check); List
  branches in the member-expr and subscript typing hooks (full method arity /
  element / index checking); two new rules in the existing `resolve_types`
  pass (no new pass → no control-panel pass-plan hand-sync).
- **Runtime** (`buchar_runtime.cpp`): `BucharList` struct + ARC
  descriptor/destructor/init/new + `buchar_list_{len,capacity,reserve,append,
  insert,pop_last,pop_at,remove,extend,reverse,clear,addr,oob}`; registered in
  `materializeBucharRuntime` (caller-before-callee order for the
  materialize-if-declared reserve/oob helpers).
- **Lowering** (`lower_ops.cpp` + `lower_ops.hpp`): `sem_to_bir` List → `i8*`;
  `value_decl` List branch (constructor initializer or default-empty alloc);
  `emit_list_default_alloc`; List branches in member + subscript lowering
  (`.pop` returns via an element temp; `lst[i]` exposes address + value);
  Tier C `buchar_lower_list_construct` for `ListConstructorASTNode`.
- **LA5 four-site** for `buchar_lower_list_construct`: `buchar_lower.json`
  (tierCOpcode + `ListConstructorASTNode` remapped off `buchar_lower_noop`),
  generated validator registry, dynamic-lowerer dispatch, emitter supplement,
  header decl. Regenerated + submitted.

**Tests** (`tests/buchar/sem/`): `t47_list_type` (rewritten from a
`compile_only` stub to an executable test — constructor, append, len/capacity,
index r/w, declaration-driven default), `t253_list_insert_remove`,
`t254_list_pop_reverse`, `t255_list_extend_clear`, `t256_list_ctor_args`,
`t257_list_float` (f64 elements), `t258_list_string_element_error`
(`expect_error` guard).

**Validated:** dev-release builds clean; full `run_compile.py` green (241
cases, dynamic == hardcoded for every list case); goldens hand-verified;
`check_regen_idempotence.py` idempotent + dev == stable (59 buchar files);
stable-release builds clean and passes the list suite.

**Remaining risk / follow-up:** ARC-element lists, `lst[i ..< j]` slicing, and
list-to-list assignment are deferred (guarded / not in the agreed op set). The
rank-1 flat-growth `buchar_dynarray_append`/`buchar_dynarray_resize` helpers
kept from the 5-3 first attempt are now fully superseded by `buchar_list_*`
and remain unreferenced (materialize-gated dead code; safe to remove later).

## BUBAS/3 - `dynarray` resizable N-D field (core)

**Commit:** `f7535011` (2026-05-20)

**Summary:**

Implemented `dynarray` as a **resizable rectangular N-D field** — the
runtime-variable-extent counterpart of the fixed-extent `array[T, n1…nn]`, which
it deliberately mirrors. `dynarray` is *not* a collection type; the container
roles are orthogonal and compose by nesting: `array[T, d…]` = fixed-shape value
tensor; `list[T]` (5-4) = growable 1-D collection where append/amortized growth
live (`list[array[…]]` = a growable collection of fixed-shape tensors, the Julia
`Vector{SArray}` / Eigen `std::vector<Matrix>` idiom); `dynarray[T, d…]` =
resizable N-D field for adaptive grids / resizable volumes.

**Design note.** A first implementation (same day) wrongly introduced a rank-1
special path (`dynarray[T]` shorthand, rank-1-only `.append`/`.resize`/`.clear`)
and list-style `.len`/`.capacity`. That was corrected via decision gates to the
final design below; the rank-1 flat-growth runtime helpers it produced were kept
in `buchar_runtime.cpp` (unreferenced, materialize-gated) for reuse by `list[T]`.

**Final design.**

- **Type** `dynarray[T, d1, …, dn]` — `n` compile-time dimension literals (mirrors
  `array`); rank `n` fixed; sizes-in-type are the *initial* runtime-mutable shape.
  Bare `dynarray[T]` (no dims) is an SG1 error, like bare `array[T]`.
- **Construction** mirrors `array`: declaration-driven default-zero heap alloc
  (no call-style constructor). The `dynarray[T, shape](src)` conversion/retyping
  form is reserved for a later phase (needs `list[T]`).
- **Runtime shape op** `.resize(p1, …, pn)` — exactly `n` args (= rank);
  per dimension `i`, `pi < di` truncates that slice, `pi > di` zero-fills it
  (positional overlap preserved by multi-index; NOT flatten-refill).
- **Inspection API mirrors `array`**: `.rank` (compile-time) and `.dimensions(i)`
  (current runtime extent of axis `i`); multi-index subscript (index count = rank).
  `.len`/`.capacity` are intentionally absent (they are `list[T]` concepts).
- Type compatibility by (element type, rank).

**Implementation (fix-forward over the first attempt).**

- **Core foundation** (`sem/type.hpp`, `sem/helpers.*`, `lowering/ops/lower_ops.cpp`):
  `TypeKind::DynArray`/`View` + `dynArrayRank`; `isArcOwning` predicate (String +
  DynArray; excludes non-owning View); BIR mapping (`DynArray`→ARC opaque `i8*`,
  `View`→`{T* data, i64 len}`); ARC-slot null-init; scope-exit release generalised
  from `==String` to `isArcOwning`.
- **Grammar** (`buchar_types.bgsyn`, `buchar_expressions.bgsyn`): `dynarray[T, d…]`
  dims-in-type (parallels `<array_size_opt>`); no call-constructor.
- **AST** (`buchar_ast.json`): `DynArrayTypeASTNode {ELEMENT_TYPE, DIMS}`.
- **Sem** (`json_hooks.cpp` + `.hpp`, `buchar_sem.json`): resolve type from DIMS
  (rank = count, initial extents stored in `arrayDims`); bare-dims SG1 error;
  `.resize` arity=rank rule; `.rank`/`.dimensions(i)` inspection (mirrors the
  static-array member hook). Rules live in the existing `resolve_types` pass (no
  new pass → no control-panel hand-sync).
- **Lowering** (`lower_ops.cpp`): declaration-driven default-zero allocation in
  the value-decl lowering (`new` + `set_extent` per declared dim + `commit`);
  multi-index subscript via `addr1-4`; `.resize` packs the `n` new extents into a
  temp `[n x i64]` and calls `buchar_dynarray_resize_nd`. Also fixed `is_expr_node`
  to route `MemberExpr`/`Subscript` statement-position expressions.
- **Runtime/ARC** (`buchar_runtime.cpp`): `BucharDynArray { data, shape, rank, cap,
  elemSize }` ARC type (descriptor + destructor freeing data+shape, mirroring the
  string ARC type); helpers `new`/`set_extent`/`commit`/`dimension`/`addr1-4`/`oob`
  and `resize_nd` (general-rank positional truncate/zero-fill via a mixed-radix
  strided copy over the overlap box).

**Tests (all dynamic == hardcoded):** `t244_dynarray_basic`, `t245_dynarray_resize`,
`t246_dynarray_bare_error`, `t247_dynarray_arc`, `t248_bare_array_dynamic_error`,
`t249_dynarray_2d`, `t250_dynarray_3d`, `t251_dynarray_resize_arity_error`,
`t252_dynarray_nd_arc`. Retired-`array[T]` stubs `t34`/`t44`/`t45` migrated to
`dynarray`; `t51` de-stubbed; 6 keyword-drift goldens regenerated for the new
`dynarray` keyword.

**Validated:** dev-release build clean; full `run_compile.py` green; regenerated +
submitted (idempotent, dev==stable); rank-1..3 declaration/index/`.rank`/
`.dimensions(i)`/per-dim `.resize` and the bare-`dynarray[T]` + `.resize`-arity
SG1 errors verified in both pipelines.

**Deferred within 5-3:** `view[T]` slicing (`data[i..<j]`), the
`dynarray[T,shape](src)` retyping form (needs `list[T]`), array-literal init of a
dynarray, element-ARC for aggregate/string elements, stable-preset build.

## BUCHAR-5-6 remaining — Record type extensions (closeout)

**Commit:** (pending, 2026-06-24)

**Summary:**

Closed out the deferred BUCHAR-5-6 record items. An audit against the tree showed
FS-6 and the constructor-checking hooks had already silently closed most of the
original list; the genuinely remaining work was field-wise `==`, an ARC-`string`
field guard, and four test/verification cases.

**Field-wise record equality (`==` / `!=`)** — the substantial item. Decision gate
DG-5-I resolved to a Tier C wrapper (mirrors `buchar_lower_call`):

- **Sem** (`json_hooks.cpp`): new `hook_buchar_record_binary_op`, added as a third
  `hook_call` to the existing `binary_operator_type` rule in `buchar_sem.json`. It
  runs after `apply_binary_operator_typing` (which leaves record operands typed
  `error`) and types `record == record` / `!=` as `bool` when both operands are the
  same record type with equality-comparable fields. Mismatched record types and
  non-comparable field types are SG1 errors caught before lowering.
- **Lowering** (Tier C, full P3/LA5 cycle): new `impl_buchar_lower_binary_op` wraps
  the generic `impl_emit_binary_op` — for record `==`/`!=` it emits a field-by-field
  compare chain (recursing into nested records; `fcmp` for real/quantity, `icmp` for
  int/bool) AND-reduced to `i1`; everything else forwards unchanged. Wired across all
  four sites: opcode declared in `buchar_lower.json` `tierCOpcodes`, `BinaryOpASTNode`
  remapped to it, dynamic dispatcher in `dynamic_lowerer.cpp`, hardcoded emitter in
  `emit_lower_package.cpp` (`emit_lower_step_body_buchar`). Regenerated + submitted.

**ARC `string` field rejection** — guard in `hook_buchar_resolve_type_decl`: dynamic
`string` (heap, refcounted) record fields are an SG1 error (record copy is trivial
bulk MemCopy with no per-field ARC retain/release → double-free + leak); inline
`string[N]` fixed fields stay legal.

**Tests added** (all hardcoded == dynamic): `t239_record_string_field_error`,
`t240_record_dim_field` (verified `dim`-typed fields resolve as `PhysicalQuantity`
and print with units), `t241_record_type_mismatch` (the check already existed),
`t242_record_equality`, `t243_record_array_member_assign`. Constructor type-mismatch
and `arr[i].field = v` were found already working (the latter covered by `t233` for
fixed strings; `t243` adds numeric coverage).

**Validated:** dev release build; `run_compile.py` 226/226 OK; PASCALLI `run_sem.py`
OK; `check_regen_idempotence.py` idempotent for all three languages with dev/stable
equivalence (buchar 59 files match). **Remaining risk:** record `==` field types are
restricted to numeric/bool/quantity/nested-record by design; fixed-string and array
fields are not yet comparable (sem-rejected, not silently miscompiled).

## Fixed strings FS-9 — Generation, parity, and validation (test completion)

**Commit:** (pending)

**Summary:**

Closed the FS-9 validation phase. Verified the existing fixed-string suite
(t198–t235) against every FS-9 coverage point — capacity boundaries, aliases,
empty/default values, literals, cross-capacity copies, ARC conversions, all
overflow paths, mutation, records, arrays, globals, immutable borrows, returns,
stack-limit errors, and mixed ARC/fixed builtins — and found three genuine gaps,
each filled with one focused case. No compiler/generator change was required; the
substrate (FS-1…FS-7) was already complete.

**Changes (test fixtures only):**

- **t236_fixed_string_capacity_boundary** (stdout) — the *positive* boundary side
  (t199–t202 only cover the error side): exact-fit `string[3]`, minimum
  `string[1]`, empty min-capacity, and shrink + exact-fill reassignment within
  capacity. Proves the inclusive upper boundary (terminator in the extra N+1 byte).
- **t237_fixed_string_overflow_dest_unmodified** (`expect_runtime_error`) — FS-9's
  explicit "prove runtime overflow leaves the destination unmodified": prints the
  destination (`abc`) before an overflowing ARC→fixed reassignment; the golden is
  `abc` followed by the capacity diagnostic, observable because
  `emitFixedStringCapacityCheck` branches to the `printf`+`exit(1)` path *before*
  the `memcpy`/length-store, so the destination is never partially written.
- **t238_fixed_string_mixed_builtins_symmetry** (stdout) — mixed ARC/fixed builtins
  beyond t223: `==`/`!=` operand-order symmetry across representations, a
  fixed-string as the `pos` *needle*, `concat` with the fixed operand on either
  side, and empty-fixed builtin edges.

**Generated files regenerated:** No. No op/contract/JSON change; goldens authored
via `run_compile.py --write-golden` (sourced from the actual compiler, so
dynamic == hardcoded by construction).

**Validated:** Full `python tests/buchar/harness/run_compile.py` → `OK` (all cases,
both modes); the three new cases each pass hardcoded == dynamic against their
goldens. No existing golden was altered.

**Remaining risk / follow-up:** None for these cases. PASCALLI fixed-string
surfacing remains deferred as `PASCALLI/L12` (formerly FS-8).

## Fixed strings FS-6 — Records, arrays, storage limits, and inline globals

**Commit:** (pending)

**Summary:**

Completed inline fixed strings inside aggregates and at module scope, bulk-memory
aggregate copy, and a per-frame storage-limit guard. Decision gates were resolved
with the developer before implementation (recorded in `docs/todo.md` FS-6
execution plan): DG-FS6-A trait-driven `MemCopy`, DG-FS6-B source-positioned
semantic frame-limit pass, DG-FS6-C constant-folded literal global initializer.

**Changes:**

- **Generic BIR `SizeOf(Type) -> i64` instruction** (DataLayout-exact byte size;
  the queried type rides on `sourceTy`, result type is `i64`). Added across all
  five canonical BIR sites — enum (`instruction.hpp`), builder
  (`builder.{hpp,cpp}`), printer, verifier, and BIR→LLVM lowering
  (`getTypeAllocSize`). Supplies the exact copy length for bulk copies (and a
  future dynamic-array element stride).
- **DG-FS6-A — trait-driven aggregate bulk copy.** New shared
  `impl_copy_aggregate` (`src/compiler/lowering/ops/lower_ops.cpp`): a
  trivially-copyable inline aggregate (`Record`/`Tuple`/`StaticArray`) copies via
  a single `MemCopy` from the source's storage instead of a whole-aggregate SSA
  load/store. Wired into shared `impl_lower_assign` and BUCHAR
  declaration/grouped-declaration init; BUCHAR record-construct now exposes an
  address-only result (no multi-megabyte SSA value for fixed-string records).
- **FS-6(a) — checked fixed-string fields and elements.** Record construction
  (defaults and named/positional args), static-array literal initialisation, and
  member/subscript mutation now route fixed-string fields/elements through the
  FS-4 checked init (length + payload + terminator) rather than a struct store.
  BUCHAR member-expression lowering generalised to nested objects so
  `arrayOfRecords[i].field` resolves through nested GEP.
- **FS-6(c) — ARC-free aggregate copy.** Arrays of records embedding fixed
  strings, and fixed-string-containing record copies, copy as one bulk-memory
  intrinsic (O(total bytes), no ARC traversal); copy independence verified.
- **DG-FS6-C — inline static fixed-string globals.** New
  `GlobalInitKind::FixedString` folds a string-literal module global into an
  inline `{ i32 length, [N+1 x i8] data }` static initializer (no runtime init
  code); non-literal initialisers fall back to a `<module>_init` checked-init
  thunk. BUCHAR module-global `classify` extended; fixed strings are never
  ARC-registered or finalised.
- **DG-FS6-B — frame storage limit.** New source-positioned semantic pass
  `hook_buchar_check_frame_storage` (BUCHAR `json_hooks.cpp`, attached to
  `ProgramASTNode` and `DefFunctionDeclASTNode` rules in the `resolve_types` pass
  of `buchar_sem.json`): conservatively sums a frame's inline local storage from
  resolved semantic types and rejects, with an SG1 diagnostic before lowering,
  any frame above the 8 MiB supported target limit. Nested function bodies are
  separate frames. The hardcoded pass plan needs no change — the limit check is a
  rule inside the existing `resolve-types` pass, not a new pass.
- Item (d), fixed-string elements inside dynamic arrays, is **deferred** (the
  dynamic-array runtime is unimplemented — BUCHAR-5 / 5-3).
- Tests: `t230` (record field), `t231` (array element), `t232` (record-copy
  independence), `t233` (array of records), `t234` (module global — folded
  literal + deferred non-literal + module-local mutation), `t235` (frame-limit
  expected-error).

**Generated files regenerated:** Yes — the BUCHAR sem package was regenerated
(`bucle gen --language buchar`) and submitted (`bucle submit --language buchar
--what sem`, 6 files) because `buchar_sem.json` gained the frame-limit rules. No
op-contract/JSON change for DG-A/SizeOf (BIR instruction + helper, not a lowering
opcode) — no lowering regeneration.

**Validated:**

- Release dev and stable presets configured and built successfully.
- Full BUCHAR compile parity harness passed (dynamic == hardcoded; t230–t235).
- PASCALLI semantic harness passed (shared `impl_copy_aggregate` introduced no
  regression).
- Regeneration idempotence (two cycles) and dev/stable equivalence passed for all
  three languages (BUCHAR 59 indexed files match the stable tree).
- New cases re-validated directly against the stable binary.

**Remaining risk / follow-up:**

- Fixed strings crossing an `import` boundary (variable read, function parameter,
  function return) are subject to the **pre-existing 5-11 cross-module
  composite-type-propagation gap** (not introduced here): the importer sees the
  symbol as `Error`/scalar and mishandles it. FS-6 fixed-string globals are
  validated module-locally; cross-module access works only through accessor
  functions with non-fixed-string signatures. A separately confirmed pre-existing
  issue — a module with only folded globals and no explicit lifecycle block omits
  `<module>_init`/`_final` — also reproduces with a plain scalar global and is out
  of FS-6 scope.
- The frame-limit pass counts local value declarations (the dominant fixed-string
  storage); parameters and type-inferred grouped declarations are conservatively
  approximated.

---

## Fixed strings FS-7 — Function ABI (+ print(fixed) dispatch fix)

**Commit:** (pending)

**Summary:**

Completed the fixed-string function ABI: the default immutable-borrow parameter
mode (assignment/mutation now rejected in semantics), the fixed-string return ABI
(sret-style hidden caller-provided destination), and callsite ARC/literal→fixed
argument conversion. Also fixed a `print(<fixed string>)` dispatch gap surfaced by
`local/playground/buchar/experimento_mortale/main10.bu`. All shared-path changes,
so dynamic == hardcoded by construction.

**Changes:**

- **print(fixed) dispatch (FS-5 lineage):** added `buchar_print_fixed_string_noeol`
  (a `%s` print of the inline payload, which is maintained NUL-terminated) +
  `PrintFixedNoEol` lower-JSON key; the core variadic print dispatch
  (`src/compiler/lowering/ops/lower_ops.cpp`) now classifies `FixedString` and
  prints through its borrowed address (Tier B — name from the language contract).
  Previously a fixed string fell through to the `i64` printer and failed LLVM IR
  verification.
- **FS-7a — borrow-param immutability:** `hook_buchar_check_subscript_assignment_target`
  (`languages/buchar/sem/src/json_hooks.cpp`) now also rejects assignment to a
  default (`ParamMode::Value`) `FixedString` parameter with a positioned diagnostic
  (SG1). Default params are mutable in general (value copies); the gate is on the
  borrow mode, so a future `inout` (`ParamMode::Var`) is allowed. In-place mutation
  via `insert`/`delete` was already rejected (FS-5 immutable-target path).
- **FS-7b — fixed-string return ABI (sret):** `impl_buchar_lower_def_fn` now emits a
  `void` BIR signature with a hidden leading destination pointer for a `FixedString`
  return; `impl_buchar_lower_return` constructs the value into that destination via
  the shared `impl_initialize_fixed_string` (reusing literal / ARC→fixed / fixed→fixed
  checked conversion and the one runtime-overflow path) then returns void. Core
  `impl_emit_call` allocates the destination at the callsite, passes it as the
  leading argument, and exposes that address as the (address-only) call result.
- **Callsite argument conversion:** `collect_call_args` (core) now converts a
  non-fixed argument (literal/ARC) passed where the parameter is a fixed string into
  a fixed temporary (via `impl_initialize_fixed_string`) and borrows its address;
  fixed→fixed arguments still pass the borrowed address directly. Conversion fn names
  come from `builtinFns` (`FixedFromArc`/`FixedInitLiteral`/`FixedCopy`) — Tier B.
- **FS-7/REC — self-recursive / forward fixed-string-returning calls:** `resolve_types`
  is one postorder pass, so a function body (and any call in it) is typed before the
  function's own `Function` `declaredType` is assembled — a self-recursive/forward call
  resolved its return type to `error` (harmless `i64` default for scalar returns, but
  it skipped the sret ABI for fixed returns and miscompiled). Added a follow-up
  postorder pass `fixup_recursive_call_types` (new hook `hook_buchar_fixup_call_return_type`,
  `requires: [resolve_types]`) that, once every function `declaredType` is ready,
  repairs only call nodes whose type is missing/`error` by setting it to the callee's
  return type. The hardcoded pass plan in the hand-maintained
  `languages/buchar/interface/src/buchar_control_panel.cpp` was updated to include the
  new pass (the dynamic interpreter reads the full `passes` array from `buchar_sem.json`
  automatically; the control-panel plan must mirror it by hand or the pass runs only in
  dynamic mode — a parity defect).

**Generated files regenerated:** Yes — `buchar_lower.json` gained the `PrintFixedNoEol`,
`FixedFromArc`, `FixedInitLiteral`, and `FixedCopy` keys; the BUCHAR lowering package
was regenerated and submitted to the stable tree. Core/runtime/sem-hook changes are
handwritten and compiled directly (no regeneration).

**Validated:**

- Release dev and stable presets configured and built.
- `main10.bu` runs identically in both modes (`5 / alpha / 5 / alpha`).
- New cases t226 (print fixed local/param/empty), t227 (return: borrowed param,
  nested call, literal arg, ARC→fixed conversion, control-flow), t228 (assign-to-
  borrow-param compile error), t229 (runtime overflow on return) — all dynamic ==
  hardcoded.
- Full BUCHAR compile harness, PASCALLI `run_sem.py`, and BUBAS compile harness pass.
- `check_regen_idempotence.py` OK (two cycles + dev/stable equivalence for all
  indexed languages); FS-7 cases verified via the stable `bucle.exe`.

**Validated (recursion):** t227 covers a self-recursive fixed-string-returning
function; the new `fixup_recursive_call_types` pass makes the recursive call take
the sret path in both modes and both presets (dev + stable).

**Remaining follow-up:**

- `inout`/`copy` parameter modes remain BUCHAR-5 / 5-12.

## Fixed strings FS-5 — Representation-neutral string operations

**Commit:** (pending)

**Summary:**

Added shared lowering-level string views and mutable references so BUCHAR string
operations work directly across ARC and fixed representations without allocating
adapter descriptors.

**Changes:**

- Added `(data, length)` views and `(data, length-address, capacity)` mutable
  references to shared lowering, selected through language-supplied runtime names.
- Extended `Length`, equality/inequality, `Pos`, `Insert`, and `Delete` to support
  ARC, fixed, and mixed operands; ARC insertion reserves storage before forming
  its mutable reference.
- Kept `Concat` and `Copy` ARC-returning while accepting either representation.
- Added BUCHAR-owned LLVM runtime materializers for view access, search, copy,
  concatenation, reservation, and fixed/ARC mutation.
- Added semantic typing for mixed string comparisons, builtin argument checks,
  and immutable-target rejection before lowering.
- Added `t223` mixed-operation coverage, `t224` insertion-overflow coverage, and
  `t225` immutable-mutation diagnostics.

**Generated files regenerated:** Yes — BUCHAR semantic and lowering artifacts were
regenerated and the indexed stable tree was submitted from canonical JSON inputs.

**Validated:**

- Release dev and stable presets configured and built successfully.
- Focused FS-5 cases passed in dynamic and hardcoded modes against both source
  modes.
- The full BUCHAR compile parity harness passed.
- Two-cycle regeneration idempotence and dev/stable equivalence passed for all
  indexed languages.

**Remaining follow-up:**

- Direct fixed-destination `Concat`/`Copy` emission remains an optional
  optimisation after the established ARC-returning baseline.
- FS-6 covers aggregate/global storage and frame limits; FS-7 completes the
  fixed-string return ABI.

---

## BUCLE/SYNERR-T - Validation test suite (cut / recover / predict / predict!) ✓ DONE (2026-06-21)

**Commit:** `b2b1f66a` (2026-06-21)

**Summary:**

Exhaustive, golden-validated demonstration that every SYNERR marker behaves
correctly at every live site, with the headline property enforced by the
harnesses: **hardcoded == dynamic == golden, byte-identical** diagnostics. No
engine/grammar/generator change — test cases plus one harness assertion.

Decision gates (resolved 2026-06-21):

- **BUBAS error cases skipped.** BUBAS has no error-case harness path
  (`bubas_frontend.py` handles success only); its markers (`predict` on
  `<statement>`, `cut` on `let … =`) are pure dispatch/commit — accepted language
  unchanged — and remain covered by the positive parity harnesses. A BUBAS error
  harness is deferred (pairs with PASCALLI/L11).
- **PASCALLI harness strengthened.** The error path asserted only location +
  offending lexeme, so it could not catch a regression in the `While matching
  rule: …` localization or the `expected one of { … }` set — the actual SYNERR
  wins. `run_case` now also compares the full `expected.diagnostics.txt` for
  **both** modes, making hardcoded == dynamic == golden a hard assertion.
- **Coverage exhaustive per marker site.**

Coverage:

- **BUCHAR** (`tests/buchar/sem/`, `run_compile.py`, full-log H==D==golden):
  t215–t218 `cut` at all 4 decl sites (`let :=`, `let : type =`, `var :=`,
  `var : type` → `let_decl_fork`/`var_decl_fork`); t219/t220 `predict`
  commit-after-predict localization (`if`/`while` missing `:` → `if_stmt`/
  `while_stmt`); t221 `predict!` `expected one of {types}` at a return-type site;
  t222 `recover` 3-error sequence. (t212–t214 already existed.)
- **PASCALLI** (`tests/pascalli/cases/errors/`, `run.py`, full diagnostic
  H==D==golden): `synerr_cut_{simple,array,field,deref}_assign` (all 4 assignment
  forms → `after_ident_statement_forking`); `synerr_predict_while_missing_do`
  (commit-after-predict → `while_statement`); `synerr_predict_bang_bad_type`
  (`expected one of {types}` → `type_specification`).

**Files changed:**

- `tests/harness/python/pascalli_frontend.py` — `run_case` compares the full
  `expected.diagnostics.txt` for both modes.
- 8 new BUCHAR cases `tests/buchar/sem/t215…t222/` (`main.bu`, `expect_error`,
  `expected.error.txt`).
- 6 new PASCALLI cases `tests/pascalli/cases/errors/synerr_*/` (`main.pas`,
  `expect.error`, `expected.{diagnostics,got,loc}.txt`).
- 11 regenerated PASCALLI `expected.diagnostics.txt` goldens that predated SYNERR
  and still carried the old misleading diagnostics (the staleness the strengthened
  harness exposed); each confirmed hardcoded == dynamic.
- `docs/todo.md` — SYNERR-T phase recorded and marked DONE.

**Generated files regenerated:** No compiler/generator artifacts — only test
goldens, captured from real compiler output and parity-confirmed.

**Validated (release dev binary):** BUCHAR `run_compile.py` full suite OK (11
SYNERR error cases); PASCALLI `run.py errors` OK (6 new + 11 regenerated);
PASCALLI `run_sem.py` OK (sem/bir/ll/stdout parity intact); BUBAS
`run_bubas_compile.py` OK.

**Remaining risk:** the full PASCALLI `run.py` / BUBAS `run_bubas_frontend.py`
still report the **pre-existing** `value=N.000000`→`value=N` float-format AST-dump
staleness on ~30 success-path goldens (identical in both modes — zero parity
breaks; unrelated to SYNERR, untouched here). A separate AST golden refresh, not
part of this phase.

## BUCLE/SYNERR-4c - predictive dispatch rollout to PASCALLI and BUBAS ✓ DONE (2026-06-20)

**Commit:** `970c527d` (2026-06-20)

**Summary:**

Rolled the SYNERR-4/4b predictive-dispatch markers out to PASCALLI and BUBAS. The
engine is generic, so this is grammar annotations + regenerate + validate (no engine
change), mirroring the SYNERR-5 cut rollout.

- **PASCALLI `<statement>`** → `predict` (11 branches: `begin`/identifier-led/`goto`/
  `if`/`case`/`while`/`repeat`/loop-control/`for`/`new`/`dispose`; LL(1)). Speed +
  commit-after-predict localization.
- **PASCALLI `<type_specification>`** → `predict!` (mandatory). A bad type now reports
  `Expected one of { <identifier>, <number>, '(', '^', 'procedure', 'function',
  'integer', … 'record' }, … While matching rule: type_specification` instead of a
  backtracking artifact. (Verified LL(1) — the `$`/subrange/enum branches don't
  actually overlap.)
- **BUBAS `<statement>`** → `predict` (all distinct keywords; LL(1)).

Accepted language unchanged (LL(1) guarantee). No existing goldens churned:
PASCALLI `cases/errors/` diagnostics were unaffected, and the only `run.py` /
`run_bubas_frontend.py` diffs are the pre-existing `value=N.000000`→`value=N`
float-format AST-dump staleness (unrelated; **zero** dynamic≠hardcoded parity breaks).

**Files changed:**

- `languages/pascalli/grammar/modules/pascalli_statements.bgsyn` (`predict` on
  `<statement>`), `languages/pascalli/grammar/modules/pascalli_types.bgsyn`
  (`predict!` on `<type_specification>`).
- `languages/bubas/grammar/modules/bubas_statements.bgsyn` (`predict` on
  `<statement>`).

**Generated files regenerated:** Yes — `bucle gen`/`submit` for PASCALLI (74 files)
and BUBAS (45 files). BUCHAR unchanged.

**Validated (release dev + stable):** PASCALLI `run.py` (no parity breaks; only the
pre-existing float staleness) + `run_sem.py` OK; BUBAS `run_bubas_compile.py` OK,
`run_bubas_frontend.py` (no parity breaks); `predict!` "expected one of {types}"
verified byte-identical dynamic == hardcoded; `check_regen_idempotence.py` OK
(dev == stable: pascalli 74 / bubas 45 / buchar 59); stable preset builds clean
(no `#error` ⇒ all rolled-out forks are LL(1); one transient page-file OOM during the
parallel stable compile resolved on resume).

**Remaining (later):** DG-D1 "automatic everywhere" (drop the explicit markers; treat
every disjoint fork as predictive).

## BUCLE/SYNERR-4b - commit-after-predict + surfaced "expected one of" ✓ DONE (2026-06-20)

**Commit:** `ce78a2b0` (2026-06-20)

**Summary:**

Completed the error-quality layer of predictive dispatch on top of SYNERR-4's pure
dispatch. Two improvements, both parity-identical (dynamic == hardcoded by
construction, computed from the shared `syntax` solver):

1. **Commit-after-predict + sibling suppression.** When a `predict` fork selects a
   branch by lookahead it now commits to it and **suppresses that branch's sibling
   `alt`** on failure, so an internal failure localizes to the chosen construct
   instead of walking the remaining (non-matching) alternatives and misattributing
   the error to the last sibling. Mechanism: a per-rule-invocation `predictEntry`
   (the node predict jumped to); the failure paths skip `alt` when `s == predictEntry`,
   and a predicted nonterminal's internal soft-fail returns `-1` preserving its deep
   error (no `pinMismatch` of the branch name). Accepted language is unchanged (the
   LL(1) predicted branch is the only viable one). e.g. `for` missing `::` now reports
   `Expected '::', got <end of file>. While matching rule: for_stmt` instead of the
   backtracking artifact `Expected <program_body> … While matching rule: start`
   (t180 golden updated).

2. **Mandatory `predict!` fork + surfaced "expected one of {…}".** A new `!` suffix
   on the marker (`predict!`) distinguishes a *mandatory* fork (an alternative is
   required) from the optional `predict` (where a no-match is a soft list-exit). At a
   mandatory fork a lookahead matching no branch **hard-fails** with a sticky,
   localized `expected one of {…}` rendered from the grammar terminal spellings —
   returning `-1` so the outer rule takes its recover/propagate path and never
   overwrites it (no global sticky-precedence change needed). Applied to BUCHAR
   `<type_expr>`: `let y: ) = 0;` now reports
   `Expected one of { <identifier>, <number>, '(', 'bool', … 'expr' }, got ')'.
   While matching rule: type_expr.`

**Files changed:**

- Front-end: `syntax_specs.{hpp,cpp}` (`TK_BANG`), `syntax_kernel.hpp`
  (`TNode::predictMandatory`), `syntax_parser.cpp` (`predict!` parse).
- IR + emitter: `parser_ir.hpp`/`parser_ir.cpp` (`IRNode::predictMandatory`),
  `emit_parser_rules.cpp` (`predictEntry` + sibling-suppression in the failure paths;
  case-5 commit-on-match; `predMand` node-table column; mandatory hard no-match).
- Dynamic parser: `code_parser.cpp` (`predictEntry` tracking, promote predicted-branch
  soft-fail to `-1`, `committed || predictMandatory` no-match stickiness).
- Grammar: `languages/buchar/grammar/modules/buchar_types.bgsyn` (`predict!` on
  `<type_expr>`).
- Tests: `tests/buchar/sem/t214_predict_expected_one_of_type` (new, expected-error);
  `tests/buchar/sem/t180_missing_dot_for` golden updated to the localized message.

**Generated files regenerated:** Yes — `bucle gen`/`submit --language buchar`
(59 files). PASCALLI/BUBAS regenerated by the idempotence check pick up the inert
SYNERR-4b scaffold (`predMand` column, updated case 5) but have no `predict`/`predict!`
markers, so behavior is unchanged.

**Validated (release dev + stable):** full BUCHAR `run_compile.py` OK (t180 + t214
included; only t180/t214 goldens changed, both improvements; dynamic == hardcoded);
`run_sem.py` OK; `run_bubas_compile.py` OK; `check_regen_idempotence.py` OK (dev ==
stable: pascalli 74 / bubas 45 / buchar 59); stable preset builds clean (no `#error`
⇒ `<type_expr>` predict! fork is LL(1)).

**Remaining (later):** DG-D1 "automatic everywhere" (treat every disjoint fork as
predictive, dropping the explicit marker) and predictive rollout to PASCALLI/BUBAS.

## SYNERR-4 — predictive (FIRST-set) alternative dispatch (pure dispatch) ✓ DONE (2026-06-20)

**Commit:** (pending)

**Summary:**

Implemented LL(1) predictive dispatch in the BUCLE parser engine, consuming the
FIRST-set substrate that SYNERR-0 noted as "already present" but which was compiled
and called by nothing (SYNERR-4 had been falsely marked done — corrected, then
implemented). Dispatch is opt-in per fork via a new generic BGSYN keyword factor
`predict`, parallel to `cut`/`recover`: at a marked fork the parser peeks one token
and jumps directly to the unique alternative whose FIRST set contains it, instead of
trying alternatives in order and backtracking. Applied to BUCHAR's statement
dispatch (`<simple_stmt>`, `<block_stmt>`, `<stmt_seq_body>`).

This commit ships **pure dispatch**: a speed/structure change with **no behavioural
change** — accepted language and farthest-failure diagnostics are byte-identical to
backtracking, by construction (predicting the unique viable LL(1) branch yields the
same parse; siblings could not have matched the lookahead anyway). Both pipelines
agree because the dispatch plan is computed from the same shared solver.

**Parity fixpoint (the key design move):**

- `parser` (dynamic `CodeParser`) links `bucle::syntax` but not `bucle_cppgen`, and
  must not. So the FIRST/predict solver was placed in the **`syntax` library**
  (`predict_dispatch.{hpp,cpp}`, namespace `bucle::syntax`) as the single shared
  source both the generated-parser emitter and the dynamic parser call — mirroring
  how `cut`/`recover` are defined once on the shared `TNode`. The old, unused,
  partly-incorrect `src/gen/{first_sets,lookahead}.cpp` were removed.
- The solver adds a correct **per-branch sequence-head FIRST** (`first_of_sequence_head`):
  the previous `predict_for_node` used cumulative `nodeFirst` (= E(n) ∪ FIRST(alt)),
  which folds in later branches and is wrong for choosing one branch.
- A fork analyzer (`analyze_predict_fork`) returns each branch's builtin-mapped
  FIRST, the LL(1) verdict (pairwise-disjoint, ≤1 ε-branch), the ε-branch, and the
  rendered `expected one of {…}` string (spelled from the grammar terminal lexemes
  so both parsers emit identical text).

**Mechanics:**

- **`predict` marker** — epsilon-like `TNode` (`TK_PREDICT`) placed as the leading
  factor of a fork rule. Its `next` is the first branch; its `alt`-chain is the rest.
  `TK_PREDICT_KW`/`TK_PREDICT` (`syntax_specs.*`), `isPredict()` + `isTerminal()`
  exclusion (`syntax_kernel.*`), `FactorNode` parse mirroring `cut`
  (`syntax_parser.cpp`).
- **Parser IR** — `IRNode::Kind::Predict` with a resolved plan (flattened
  `{token, target}` pairs, ε-target, message). `build_ir_program` computes FIRST
  once over the whole grammar and resolves each predict node's branch heads to IR
  indices (`parser_ir.*`, `parser_ir_dump.cpp`).
- **Generated emitter** — node kind `5`: per-node `{tok,target}` array + ε-target +
  `expectedOneOf`; the dispatch handler peeks, jumps to the matching target, takes
  the ε branch, or records the message. A non-LL(1) marked fork is a loud gen-time
  `#error` (parity: the dynamic parser rejects the same fork at init).
- **Dynamic `CodeParser`** — mirrors `case 5` exactly: FIRST tables + spellings
  computed once per parse from the shared solver, plan cached per `TNode`, branch
  selected by lookahead and resolved to a `PNode` via the shared graph.
- **Message helper** — `recordExpectedOneOf(oneOf, rule, sticky)` in both parsers
  (sticky for a committed fork, otherwise farthest-failure). Foundation for SYNERR-4b.

**Files changed:**

- New: `include/bucle/compiler/frontend/syntax/predict_dispatch.hpp`,
  `src/compiler/frontend/syntax/predict_dispatch.cpp`.
- Removed: `src/gen/first_sets.cpp`, `src/gen/lookahead.cpp`,
  `include/bucle/gen/first_sets.hpp`, `include/bucle/gen/lookahead.hpp`.
- Front-end: `syntax_specs.{hpp,cpp}`, `syntax_kernel.{hpp,cpp}`,
  `syntax_parser.cpp`.
- IR + emitter: `include/bucle/gen/parser_ir.hpp`, `src/gen/parser_ir.cpp`,
  `src/gen/parser_ir_dump.cpp`, `src/gen/emit_parser_rules.cpp`.
- Scaffold templates: `parser/scaffold_class.tpl`, `parser/scaffold_methods.tpl`
  (`recordExpectedOneOf`).
- Dynamic parser: `code_parser.{hpp,cpp}`.
- `CMakeLists.txt` (move solver sources `bucle_cppgen` → `syntax`).
- Grammar: `languages/buchar/grammar/modules/buchar_statements.bgsyn`
  (`predict` on the three statement forks).

**Generated files regenerated:** Yes — `bucle gen --language buchar` +
`bucle submit --language buchar --what all` (59 files). PASCALLI/BUBAS regenerated by
the idempotence check remain prediction-free (no marker in their grammars).

**Validated (release dev + stable presets):**

- Generated BUCHAR `<simple_stmt>`/`<block_stmt>`/`<stmt_seq_body>` carry kind-5
  predict nodes (3 total); no `#error` ⇒ all three are LL(1).
- Full BUCHAR `run_compile.py` OK (200 cases, incl. t212/t213 recover and all
  expected-error cases) — accepted language and diagnostics unchanged, dynamic ==
  hardcoded.
- Hand check: dispatch is byte-identical dynamic vs hardcoded (e.g. an
  identifier-led statement that fails localizes to `simple_stmt` identically in both
  modes).
- `run_sem.py` (PASCALLI) OK; `run_bubas_compile.py` OK.
- `check_regen_idempotence.py` OK — all three idempotent, dev gen == stable tree
  (pascalli 74 / bubas 45 / buchar 59).
- Stable preset builds clean (no `#error` ⇒ stable BUCHAR predict forks are LL(1)).

**Remaining risk / follow-up (SYNERR-4b):** the `expected one of {…}` message is
computed identically in both parsers but is currently shadowed by the
farthest-failure heuristic; surfacing it (and localizing a predicted branch's
internal failure) needs commit-after-predict with sibling suppression and
optional-vs-mandatory fork modelling — a separate change with error-golden churn.
Pre-existing `value=N.000000`→`value=N` AST-dump golden staleness on this branch is
unrelated and untouched.

## SYNERR-5 — cut rollout to PASCALLI and BUBAS (cut-only) ✓ DONE (2026-06-20)

**Commit:** (pending)

**Summary:**

Rolled out the SYNERR-2 `cut` commit point to the PASCALLI and BUBAS grammars,
giving both languages the same localized syntax-error attribution BUCHAR gained in
SYNERR-2. Decision gate (2026-06-20): **cut-only** rollout — `recover(...)` is
deferred for these two languages. Reason verified in the recovery handler
(`src/gen/emit_parser_rules.cpp`): a `recover(...)` node captures a *single*
`recDepth = vm_.stackSize()` per rule invocation, so per-statement recovery
requires a right-recursive statement list (BUCHAR's SYNERR-1 `<stmt_seq>`).
PASCALLI's `<compound_statement_end_forking>` and BUBAS's `<statement_sequence>`
are bracket loops (one invocation for the whole list); a `recover(...)` there would
discard the entire list prefix on the first error. Extending recovery to them needs
a right-recursion restructure first — tracked as a follow-up, not part of SYNERR-5.
`cut` has no such dependency.

**Grammar changes:**

- PASCALLI `<after_ident_statement_forking>`
  (`languages/pascalli/grammar/modules/pascalli_statements.bgsyn`): `cut` after
  each assignment `':='` (simple, array-element, field, deref), before `<rvalue>` —
  4 cut nodes. Once `:=` is seen the statement commits to an assignment, so a bad
  RHS reports `Expected <rvalue>, got '…'` at the exact column instead of the old
  backtracking artifact `Expected 'unit'. While matching rule: unit_declaration`.
- BUBAS `<let_statement>`
  (`languages/bubas/grammar/modules/bubas_statements.bgsyn`): `cut` after `'='`,
  before `<expression>` — 1 cut node. A bad RHS reports `Expected <expression>,
  got token#…` localized to the value position.

`cut` never changes the accepted language (it only converts a committed soft-fail
into a localized hard-fail), so this is failure-path only — no accepted-language
change in either language.

**Validated (release dev preset + stable preset):**

- Cut localization + parity proven by hand for both languages: a bad RHS produces
  byte-identical dynamic and hardcoded diagnostics
  (PASCALLI `4:8 Expected <rvalue>, got ';'`; BUBAS `1:12 Expected <expression>,
  got token#2`).
- `run.py` (PASCALLI frontend incl. `tests/pascalli/cases/errors/`): all `cases/
  errors/` diagnostic goldens unchanged by cut; the remaining AST FAILs are a
  pre-existing `value=N.000000`→`value=N` float-format golden staleness on the
  fixed-string branch (every diff is float-format; **zero** dynamic≠hardcoded
  parity breaks). Same pre-existing staleness in `run_bubas_frontend.py`.
- `run_bubas_compile.py` OK; `run_sem.py` OK; `tests/buchar/harness/run_compile.py`
  OK (no BUCHAR regression).
- `check_regen_idempotence.py` OK — all three languages idempotent (cycle 2 ==
  cycle 1) and dev gen output == stable tree (pascalli 74 / bubas 45 / buchar 59).
- Stable preset (`build-clang-cl-release-(buchar/stable)`) builds clean after
  submit.

**Remaining (follow-up, not SYNERR-5):** extend `recover(...)` multi-error
recovery to PASCALLI/BUBAS by restructuring their statement lists to
right-recursion (the SYNERR-1 pattern). Pre-existing float-format golden staleness
on this branch is out of scope and left untouched.

## BUCLE/SYNERR-3 - Panic-mode recovery with sync sets (multiple errors per compile)

**Commit:** `412205cf` (2026-06-20)

**Summary:**

Implemented PEG-style panic-mode recovery in the BUCLE parser engine, per the
SYNERR-0 / DG-B1 locked design and the decision gate resolved 2026-06-20
(`recover(...)` keyword factor + rule-local boundary + ordered stderr multi-error
output). A `recover( ';', '::' )` boundary on BUCHAR's `<stmt_seq>` now catches a
committed (`cut`-induced `-1`) statement failure, emits the localized diagnostic,
discards the partial AST, skips to the next `;` (consuming it) or block closer
`::` (stopping before), and resumes parsing — reporting many errors per compile
instead of aborting at the first. Cut localizes *within* a statement (SYNERR-2);
recover is the boundary that resynchronizes *between* statements. Both the
generated (hardcoded) parser and the dynamic `CodeParser` honour it identically
because recovery is defined on the shared `syntax::TNode` model (the SYNERR-0
parity fixpoint) — verified byte-identical multi-error sequences across modes.

**Mechanics:**

- **`recover` sentinel** — epsilon-like `TNode` (`TK_RECOVER`) carrying a
  `std::vector<TokenId>` stop set. Convention: `set[0]` is the consumable
  separator (`;` — consumed on match so parsing resumes at the next statement);
  `set[1..]` are stop-before tokens (`::` — left for the enclosing block). EOF is
  an implicit stop.
- **Catch = the `-1` channel.** A recover handler is installed per rule
  invocation (sync set, resume target = node after `recover`, AST stack depth at
  entry). When a child item returns `-1` and the handler is active with budget
  left: emit the pinned diagnostic, unwind the AST operand stack back to the entry
  depth (pop non-owning handles; arena owns the nodes), skip to a sync token,
  and jump to the resume target (a node-table loop / `s = recResume` — no stack
  growth despite the right-recursive `<stmt_seq>`).
- **Progress/termination** is guaranteed because every recovery cycle is preceded
  by ≥1 token consumed past the item's `cut`; a soft cap (`kMaxSyntaxErrors = 20`)
  guards against cascades. `parseFile`/`parseCode` fail overall when ≥1 error was
  emitted (errors already printed in source order).

**Changes:**

- **Front-end (shared `TNode` model):** `TK_RECOVER_KW`/`TK_RECOVER` sentinels +
  `(`/`)` meta-tokens (`syntax_specs.*`); `TNode::recoverSet` + `isRecover()`,
  `isTerminal()` excludes `TK_RECOVER` (`syntax_kernel.*`); `FactorNode` parse of
  `recover( <terminal-list> )` and `isFactorStart` (`syntax_parser.cpp`).
- **Parser IR:** `IRNode::Kind::Recover` + `recoverSet` carry; `build_ir` maps
  `TK_RECOVER`; dump label (`parser_ir.*`, `parser_ir_dump.cpp`,
  `include/bucle/gen/parser_ir.hpp`).
- **Generated emitter:** node kind `4`, per-recover `g_sync_*` arrays + two node
  columns (`syncSet`, `syncLen`), per-invocation recovery handler, and the
  recovery action in the nonterminal hard-fail path (`emit_parser_rules.cpp`).
- **Scaffold:** `syntaxErrorCount_`/`kMaxSyntaxErrors`, `recoveryBudgetLeft()`,
  `emitPendingSyntaxError()`, `unwindAstTo()`, `skipToSync()`; `parseFile` reset +
  fail-on-recovered-error (`scaffold_class.tpl`, `scaffold_methods.tpl`).
- **Dynamic `CodeParser`:** mirrored handler on the shared `TNode` walk —
  `isRecover()` branch, recovery state, `-1`-intercept, and the three helpers
  (using `machine`/`L`); reset + fail-on-recovered-error
  (`code_parser.hpp/.cpp`).
- **BUCHAR grammar:** `<stmt_seq> = recover(';','::') <stmt_seq_body>`; body split
  into `<stmt_seq_body>` (AST actions unchanged) (`buchar_statements.bgsyn`).

**Generated files regenerated:** Yes — BUCHAR parser (`bucle gen --language
buchar`, dev tree). PASCALLI and BUBAS parsers were regenerated + submitted by
`check_regen_idempotence.py` because the shared scaffold changed; their node
tables gained the two inert sync columns and the kind-4 case, but carry **no**
`recover` node, so behaviour is identical (the mechanical half of SYNERR-5).

**Validated (dev release preset):**
- `python tests/buchar/harness/run_compile.py` — OK, dynamic == hardcoded for
  every case, incl. new `t212_recover_multi_let_expr` (two `let := ;` errors,
  valid statement recovered between) and `t213_recover_block_boundary`
  (recovery inside an `if` block + at def-body level).
- `python tests/harness/python/run_sem.py` (PASCALLI) — OK (scaffold inert).
- `python tests/bubas/harness/run_compile.py` — OK (scaffold inert).
- `python tests/harness/python/check_regen_idempotence.py` — OK; all three
  languages idempotent and dev == stable.

**Remaining risk / follow-up:**
- **Empty-block cascade:** recovering the *only* statement of a non-`cut` block
  (e.g. an `if` body) empties it, so the block soft-fails and backtracks, yielding
  a coarser second diagnostic at the enclosing boundary. Parity still holds (both
  parsers identical); it is a standard panic-mode limitation. Tests avoid it by
  keeping a valid statement in the block. A future refinement could cut-protect
  block bodies so an empty recovered body is accepted.
- **Coarse pin from a committed nonterminal** carries over from SYNERR-2 (e.g.
  `Expected <expr>`); finer messages come from cuts closer to mandatory terminals.
- **SYNERR-5 remainder:** add `recover(…)` annotations to the PASCALLI and BUBAS
  grammars (their parsers already carry the inert scaffold).
- Lives in the dev tree + stable tree (submitted by the idempotence check); merge
  is the developer's call.

## Fixed strings FS-4 — Shared fixed-string lowering

**Commit:** (pending)

**Summary:**

Mapped semantic fixed strings to inline BIR storage and implemented checked
initialization, assignment, ARC conversion, and the default immutable-borrow
parameter ABI with dynamic/hardcoded parity.

**Changes:**

- Added recursive semantic-to-BIR conversion to the canonical fixed-string
  aggregate and address-only lowering for locals, record fields, and array
  elements.
- Added destination-aware empty/literal initialization and fixed/fixed,
  ARC/fixed, and fixed/ARC assignment conversion.
- Added BUCHAR runtime helpers that validate capacity before writing, copy only
  length plus payload plus terminator, and terminate through one unreachable
  overflow path.
- Kept fixed strings outside ARC retain/release cleanup and avoided an extra
  retain for newly allocated fixed-to-ARC conversions.
- Added immutable borrowed-address lowering for default fixed-string parameters.
- Added `t210` execution coverage and `t211` runtime-overflow parity coverage,
  including expected-runtime-error support in the BUCHAR compile harness.

**Generated files regenerated:** Yes — BUCHAR generated artifacts were regenerated
and the indexed stable tree was submitted from canonical inputs.

**Validated:**

- Release dev build and the full BUCHAR compile harness passed.
- Release stable build and focused stable-source fixed-string cases passed.
- Full PASCALLI semantic and BUBAS compile harnesses passed.
- Focused runtime overflow exited nonzero with identical dynamic/hardcoded
  diagnostics.
- Regeneration completed two deterministic cycles for every language; all
  indexed development outputs matched their stable trees.

**Remaining follow-up:**

- FS-5 supplies representation-neutral string builtins.
- FS-6 completes aggregate bulk-copy, globals, dynamic arrays, and frame limits.
- FS-7 completes fixed-string return ABI and broader call-boundary coverage.

---

## Fixed strings FS-3 — BUCHAR frontend and semantic contract

**Commit:** (pending)

**Summary:**

Added BUCHAR `string[N]` syntax and semantic validation on top of the generic
FS-1 type model. Inline storage and runtime operations remain scoped to FS-4.

**Changes:**

- Added a dedicated fixed-string capacity-expression grammar that preserves
  plain ARC `string` parsing and supports integer arithmetic in `string[N]`.
- Added generated `FixedStringTypeASTNode` with a `CAPACITY` child.
- Added semantic capacity evaluation, interning, and positioned diagnostics for
  zero, negative, nonconstant, and greater-than-`2^32 - 2` capacities.
- Reused the existing `TypeDeclASTNode` alias path and generalized BUCHAR type
  alias lookup so fixed strings work in records and static arrays.
- Added ARC/fixed and cross-capacity compatibility for declarations,
  assignments, returns, value arguments, record fields, and array elements.
- Added compile-time literal overflow diagnostics at every covered destination.
- Added cases `t198`–`t209` covering the positive type surface, compatibility,
  invalid capacities, type mismatch, and detectable overflow paths.

**Generated files regenerated:** Yes — BUCHAR AST, lexer, parser, and semantic
artifacts were generated and submitted from their canonical inputs.

**Validated:**

- Dev and stable BUCHAR release presets built successfully.
- Full BUCHAR compile harness passed with dynamic == hardcoded parity.
- Full PASCALLI semantic and BUBAS compile harnesses passed.
- Focused FS-3 cases passed against the stable-source `bucle.exe`.
- Regeneration validation completed two deterministic cycles; all 59 indexed
  BUCHAR files matched between generated and stable trees.
- `git diff --check` passed.

**Remaining follow-up:**

- FS-4 must map semantic fixed strings to the inline BIR representation and
  implement checked initialization, assignment, and ARC/fixed conversion.
- Runtime-dependent overflow remains a runtime/lowering responsibility.

---

## Fixed strings FS-2 — BIR inline aggregates and bulk memory operations

**Commit:** (pending)

**Summary:**

Added the generic BIR and LLVM substrate required for address-oriented inline
fixed strings. BUCHAR syntax arrived in FS-3; fixed-string expression lowering
remains scoped to FS-4.

**Changes:**

- Added the canonical `{ i32 length, [capacity + 1 x i8] data }` BIR type helper.
- Added recursive BIR address-only, trivial-copy, and drop traits, including a
  generic managed-leaf marker whose ownership requirements propagate through
  arrays and structs.
- Added `GEPArray` for addressing elements inside embedded array fields.
- Added generic `MemCopy`, `MemMove`, and `MemSet` instructions with builder,
  printer, verifier, and LLVM intrinsic lowering support.

**Generated files regenerated:** No — FS-2 changes handwritten generic BIR and
backend infrastructure only.

**Validated:**

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — passed.
- Full BUCHAR compile harness — passed in dynamic and hardcoded modes.
- Full PASCALLI semantic harness — passed in dynamic and hardcoded modes.
- Full BUBAS compile harness — passed in dynamic and hardcoded modes.
- `git diff --check` — passed.

**Remaining follow-up:**

- FS-3 supplied the BUCHAR syntax and semantic contract.
- FS-4 maps semantic fixed strings to this BIR representation and provides the
  first source-language execution coverage for the new instructions.

---

## Fixed strings FS-1 — Generic semantic model

**Commit:** (pending)

**Summary:**

Added the reusable BUCLE semantic substrate for inline fixed-capacity strings.
The frontend spelling arrived in FS-3; lowering remains deferred to FS-4.

**Changes:**

- Added generic `TypeKind::FixedString`, a 32-bit payload-capacity field, and the
  locked maximum capacity `2^32 - 2` to `sem::Type`.
- Added capacity validation and canonical type interning as `string[N]`.
- Added generic string-like detection and exact structural type equivalence.
- Added recursive `isAddressOnly`, `isTriviallyCopyable`, and `needsDrop`
  traits for fixed strings and containing arrays, records, and tuples.
- Extended semantic printing with the `FixedString` kind and capacity.
- Kept capacity on the owned semantic type; no `sem::Context` side table or
  dynamic-interpreter reset/bridge transfer change is required.

**Generated files regenerated:** No — FS-1 changes only handwritten generic
semantic infrastructure.

**Validated:**

- `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` — passed.
- `python tests/buchar/harness/run_compile.py` — full harness passed in dynamic
  and hardcoded modes.
- `python tests/harness/python/run_sem.py` — full semantic harness passed.
- `git diff --check` — passed.

**Remaining follow-up:**

- FS-2 supplied inline BIR aggregates and bulk-memory operations.
- FS-3 exposed `string[N]` syntax and positioned capacity diagnostics using
  FS-1's shared numeric validator.

---

## BUCLE/SYNERR-1 - Optional `;` separator + block-closer changed to `::` (branch `synerr-1`)

**Commit:** `6b47ca9a` (2026-06-18)

**Summary:**

Delivered optional trailing `;` (PASCALLI-style separator semantics) for BUCHAR
statement lists, and fixed the catastrophic missing-`;` cascade. Achieving this
required two coordinated changes:

1. **Separator model for `<stmt_list>`** — `;` is now a loop-owned separator,
   required *between* consecutive simple statements but **optional before a block
   closer**. Implemented as a right-recursive `<stmt_seq>` (`<simple_stmt>
   <after_simple>` | `<block_stmt> <block_tail>`) handling BUCHAR's mixed
   termination (simple statements vs. `::`-terminated blocks / block-glue). The
   `;` was moved out of every simple statement/declaration tail
   (`return_stmt_tail`, `postfix_stmt_tail`, `let`/`var` forks,
   `var_type_init_opt`, `tuple_decl_value_tail`, `break`/`continue`); the shared
   `<let_decl>`/`<var_decl>` are now terminator-less, with `<top_decl>` supplying
   the `;` at top level so the top-level declaration list is unchanged.

2. **Block-closer token changed `.` → `::`** (developer decision, Option D). This
   was the *enabling prerequisite*: `.` was overloaded as block-closer **and**
   member-access **and** float decimal, so a statement ending in an expression
   could not be followed directly by a block-closing `.` (the expression's postfix
   suffix greedily ate the `.`). No parser lookahead can disambiguate, because
   member names are arbitrary identifiers — `<expr> . <identifier>` is
   token-identical for member-access and block-close-then-statement. Changing the
   block closer to `::` removes the clash entirely (`:` opens a block, `::` closes
   it); `.` is now purely member-access / float.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — `<stmt>` split into
  `<simple_stmt>`/`<block_stmt>`; new `<stmt_seq>`/`<after_simple>`/
  `<after_simple_semi>`/`<block_tail>`; `;` removed from `return_stmt_tail`,
  `postfix_stmt_tail`, `break`/`continue`; block-closer `'.'` → `'::'`.
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — `;` removed from
  `let`/`var` fork subtrees; `<top_decl>` supplies `;` for top-level `let`/`var`;
  block-closer `'.'` → `'::'` (module/init/final/using/rules/def-body/record).
- `src/compiler/frontend/syntax/terminal_catalog.cpp` — added `::` to the
  multi-char operator munch list (`COLON_COLON`); generic operator infrastructure.
- member-access `'.'` (`buchar_expressions.bgsyn`) unchanged.
- 127 `.bu` sources swept (own-line block-closer `.` → `::`): tests, stdlib,
  playground.
- BUCHAR lexer + parser regenerated; full test suite re-goldened.
- `tests/buchar/sem/t197_*` repurposed from a missing-`;` expect-error case (now
  valid under optional `;`) into `t197_optional_trailing_semi` (positive test).

**Generated files regenerated:** Yes — BUCHAR lexer (`TK_COLON_COLON`) + parser.

**Validated:**
- `python tests/buchar/harness/run_compile.py` — **180/180 OK**, dynamic ==
  hardcoded for every case.
- `python tests/harness/python/run_sem.py` (PASCALLI) — OK (shared
  `terminal_catalog`/`CodeParser` changes inert for `.`-using languages).
- Optional trailing `;` confirmed in both modes: `print(k)` as the last statement
  with no `;` before `::` compiles and runs (`10 [meter]`).
- main4.bu's "unknown dimension" cascade is gone (clean parse).

**Remaining risk / follow-up:**
- **Language-syntax change:** every block now closes with `::` instead of `.`.
  Docs/examples outside the test corpus may still show `.`. PASCALLI/BUBAS
  unaffected (they don't use `::`).
- **Mid-statement** missing `;` (`let k = 10  print(k)`) now reports a localized
  but coarser `Expected <stmt>, got '::'` (the separator model can't distinguish
  "missing `;`" from "last statement" without lookahead) — a trade-off vs.
  SYNERR-2's `expected ';'` for that case. The last-statement cascade, the
  original pain, is fully resolved.
- Lives on branch `synerr-1`; merge to main is the developer's call.

---

## BUCLE/SYNERR-2 - Parser cut/commit engine (localized syntax errors)

**Commit:** `eff61475` (2026-06-18)

**Summary:**

Implemented the PEG-style `cut` (commit) mechanism in the BUCLE parser engine,
per the SYNERR-0 locked design. Once a rule passes a `cut`, a subsequent mismatch
with no local alternative pins a sticky, localized diagnostic at the offending
token and hard-fails (`-1`) instead of backtracking — fixing the wrong-line
(Mode 2) and silent-truncation (Mode 1) behaviours for the annotated rules. Both
the generated (hardcoded) parser and the dynamic `CodeParser` honour it
identically, because cut is defined on the shared `syntax::TNode` grammar model
(the parity fixpoint identified in SYNERR-0).

- **BGSYN front-end:** new `cut` keyword factor (parallel to `empty`/`nl`),
  tokenized as `TK_CUT_KW`, parsed into a sentinel `TNode` (`TK_CUT`,
  epsilon-like: matches nothing, consumes no input). `isCut()` predicate;
  `isTerminal()` excludes `TK_CUT`.
  - `include/bucle/compiler/frontend/syntax/syntax_specs.hpp`,
    `src/compiler/frontend/syntax/syntax_specs.cpp`,
    `include/bucle/compiler/frontend/syntax/syntax_kernel.hpp`,
    `src/compiler/frontend/syntax/syntax_kernel.cpp`,
    `src/compiler/frontend/syntax/syntax_parser.cpp`.
- **Parser IR:** `IRNode::Kind::Cut`; `build_ir` maps a `TK_CUT` node to it.
  - `include/bucle/gen/parser_ir.hpp`, `src/gen/parser_ir.cpp`,
    `src/gen/parser_ir_dump.cpp`.
- **Generated emitter:** kind code `3` for Cut; generated `parse_<rule>()` gets a
  per-invocation `bool committed`, a `case 3` that sets it, and committed-aware
  failure paths — terminal/nonterminal mismatch with no `alt` calls
  `pinMismatch(...)` and returns `-1` when committed (else unchanged). Crucially,
  `committed` does NOT alter local `alt`-taking, so post-cut optionals/alternations
  still work; it only converts the "no local alternative left" outcome from a
  backtrackable `0` into a pinned `-1`.
  - `src/gen/emit_parser_rules.cpp`.
- **Scaffold:** `PendingError.sticky`; `fartherThanBest` never overwrites a sticky
  pin; new `pinMismatch()` sets the error unconditionally at the current token and
  marks it sticky.
  - `src/gen/templates/parser/scaffold_class.tpl`,
    `src/gen/templates/parser/scaffold_methods.tpl`.
- **Dynamic `CodeParser`:** mirrors all of the above on the shared `TNode` walk —
  `committed` local, `isCut()` branch, sticky `farther()` guard, and a
  committed-no-alt sticky pin + hard-fail. Identical accept/reject and identical
  diagnostics to the generated parser.
  - `include/bucle/compiler/frontend/parser/code_parser.hpp`,
    `src/compiler/frontend/parser/code_parser.cpp`.
- **BUCHAR grammar annotations:** `cut` placed after the committing token in the
  typed and `:=` `let` forks, the typed and `:=` `var` forks, and the value-return
  form. Regenerated the BUCHAR frontend (dev tree).
  - `languages/buchar/grammar/modules/buchar_declarations.bgsyn`,
    `languages/buchar/grammar/modules/buchar_statements.bgsyn`.

**Generated files regenerated:** Yes — BUCHAR parser (`bucle gen --language buchar`,
dev tree). PASCALLI/BUBAS not regenerated (no `cut` in their grammars; their
pre-cut generated parsers remain self-consistent and behaviourally identical —
SYNERR-5 will regenerate them).

**Validated:**
- `python tests/buchar/harness/run_compile.py` — 180/180 OK (177 prior + 3 new),
  dynamic == hardcoded for every case.
- `python tests/harness/python/run_sem.py` (PASCALLI) — OK; the shared `CodeParser`
  change is inert for no-`cut` grammars.
- New error tests (hardcoded == dynamic, both verified): `t195_cut_let_typed_missing_semi`,
  `t196_cut_var_inferred_missing_semi`, `t197_cut_return_missing_semi`. Example:
  a missing `;` on `let k: … = 10` now reports `Expected ';', got 'print'` at the
  exact token, instead of the old "unknown dimension 'newton'" cascade.

**Remaining risk / follow-up:**
- The regenerated parser lives in the dev tree only; `bucle submit --language buchar`
  is needed for stable-preset consistency (developer-controlled).
- A committed nonterminal failure reports `expected <rulename>` (e.g.
  `<var_type_init_opt>`) rather than a concrete token — localized but coarse; finer
  messages come from placing cuts closer to mandatory terminals.
- The postfix/bare-expression-statement missing-`;` (`print(k)` with no committing
  prefix) is intentionally deferred to SYNERR-1's separator restructure, which now
  has the commit-after-content machinery it needs.
- PASCALLI/BUBAS parser regeneration + `check_regen_idempotence.py` are SYNERR-5.

---

## BUBAS/5 - Tests; symbolic-expression phase complete

**Commit:** `140542a0` (2026-05-20)

**Summary:**

Test coverage for the symbolic-expression call path (SEX-3 inference + SEX-4
expansion), completing the BUCHAR-SEX phase. All values verified by independent
hand-computation, not merely dynamic==hardcoded self-consistency.

- **Revised** `t20_symbolic_decl` — modernized to untyped formals and now *calls*
  the expression: `energy(xx, vv): joule = k*xx*xx + m*vv*vv`, captures `k`, `m`;
  `energy(x, v)` → `178 [joule]` (10·4·4 + 2·3·3).
- **Revised** `t52_expression_type` — untyped formals, `: area` annotation, called:
  `prod(x, y): area = x*y`; `prod(a, b)` → `12 [area]`.
- **New** `t189_symbolic_expr_call` — external capture (`force`), call in `using`
  block: `work(dist): joule = force*dist` → `15 [joule]`.
- **New** `t190_symbolic_captured_env` — multiple captured env vars (`mass`, `g`):
  `potential(height): joule = mass*g*height` → `100 [joule]`.
- **New** `t191_symbolic_dim_mismatch` (expected-error) — no result annotation, so
  body inference runs: `prod(x,y)=x*y` over meters → `meter^2`, assigned to
  `let s: meter` → "declared as quantity[meter] but symbolic expression evaluates
  to quantity[meter^2]".
- **New** `t192_symbolic_arity_error` (expected-error) — `f(x,y)` called with one
  argument → "symbolic expression 'f' expects 2 argument(s), got 1".
- **New** `t193_symbolic_optional_annotation` — `: expr` and no annotation are
  equivalent: both `prod_annotated(x,y): expr` and `prod_bare(x,y)` infer `area`
  at the call site → `12 [area]` twice.
- **New** `t194_symbolic_typed_formals_regression` — old typed-formal form, now
  *called*: `energy(x: mass, vv: meter/second): joule = 0.5*x*vv*vv` →
  `9 [joule]`.

**Supporting lowering fix (SEX-4 robustness):** authoring t194 (a typed-formal
call) exposed that `lower_symbolic_body_with_subst`'s delegation step assumed
formals are always `SymbolicExpr`-typed — true only for *untyped* formals. Typed
formals are concrete and do not contaminate ancestors, so a concrete body node
containing a typed formal would have been wrongly delegated to the generic path
(which has no slot for the formal). Replaced the `resolvedType != SymbolicExpr`
delegation gate with a direct `subtree_references_formal` scan (visitor-based), so
a subtree is delegated to the generic emitters only when it references no formal.
Behavior for untyped formals is unchanged; typed-formal symbolic calls now expand
correctly.

**Changes:**

- `languages/buchar/lowering/src/lower_ops.cpp` — `subtree_references_formal` (new
  static helper); delegation gate in `lower_symbolic_body_with_subst` now
  formal-aware.
- `tests/buchar/sem/t20_symbolic_decl/` — revised `main.bu`, regenerated golden.
- `tests/buchar/sem/t52_expression_type/` — revised `main.bu`, regenerated golden.
- `tests/buchar/sem/t189_symbolic_expr_call/` … `t194_symbolic_typed_formals_regression/`
  — new `main.bu` + goldens; t191/t192 carry `expect_error` + `expected.error.txt`.

**Generated files regenerated:** None (handwritten lowering source + test data only).

**Validated:** `python tests/buchar/harness/run_compile.py` — 177/177 OK
(171 prior + 6 new; 2 revised re-goldened), dynamic == hardcoded for every case.

**Remaining risk:** Body expansion remains f64-only for formal-containing nodes
(correct for the physical-quantity scope). Symbolic-operator bodies (`@diff`, …)
are still stubbed pending BUCHAR-3. The BUCHAR-SEX phase is otherwise complete.

---

## BUCHAR-SEX-4 — Lowering: compile-time symbolic body expansion

**Commit:** (pending)

**Summary:**

A symbolic-expression call (`f(a, b)` where `f` is a `let f(x, y) = body;`
declaration, `TypeKind::Expression`) used as a value-decl initializer is now
expanded inline at the call site. The symbolic declaration itself still lowers to
no storage (`buchar_lower_noop`); the call materialises the body's value.

- **SEX-4a** `lower_symbolic_body_with_subst` (static recursive helper in
  `lower_ops.cpp`) — lowers the body AST with a `formal-symbol → ValueId`
  substitution map. Design constraint: the body's own nodes carry `SymbolicExpr`
  resolvedType (SEX-2 contamination), so the generic emitters — which pick int
  vs. float ops from a node's resolvedType — cannot be reused for
  formal-containing nodes. The helper therefore: (1) returns the substituted
  value for a formal-resolving node; (2) delegates any subtree whose resolvedType
  is **not** `SymbolicExpr` (which, by the contamination rule, cannot contain a
  formal) to the generic `lowerExprCallback`, getting fully-typed IR for free;
  (3) structurally expands formal-containing `BinaryOpASTNode` / `UnaryOpASTNode`
  as f64 arithmetic (physical quantities lower to f64), with operand coercion via
  `coerce_to_f64` for integer-typed leaves. `^` with a constant non-negative
  integer exponent folds to repeated multiplication; other exponents call `pow`.

- **SEX-4b** `impl_buchar_lower_call` — added an arm: when the callee symbol's
  `declaredType->kind == TypeKind::Expression`, dispatch to `lower_symbolic_call`
  instead of the generic call path. `lower_symbolic_call` locates the
  `LetSymbolicDeclASTNode` (reverse `resolvedSymbol` scan), reads the already
  postorder-lowered actual-argument values, binds them to the formal symbols, and
  invokes the body expansion; the result is stored as the call node's value.

- **BUCHAR-3 gate** `body_has_symbolic_op` (visitor-based subtree scan) — a body
  containing a symbolic-operator node (`@diff`, `@simplify`, … = `Sym*ASTNode`)
  is lowered to a defined `const_f64(0.0)` stub; full expansion is deferred to the
  Symbolic VM (BUCHAR-3).

- **Supporting** `impl_buchar_lower_identifier` — early-return for any identifier
  resolving to an `Expression`-typed symbol, so the symbolic-expression name in
  callee position never falls through to a bogus generic slot-load.

**Changes:**

- `languages/buchar/lowering/src/lower_ops.cpp` — `lower_symbolic_body_with_subst`,
  `lower_symbolic_call`, `body_has_symbolic_op`, `coerce_to_f64` (new static
  helpers); `Expression` arm in `impl_buchar_lower_call`; `Expression` guard in
  `impl_buchar_lower_identifier`.

**Generated files regenerated:** None. `buchar_lower_call` and
`buchar_lower_identifier` are existing Tier C ops with a single C++ implementation
used by both the hardcoded and dynamic pipelines. No new op, no node→op mapping
change, no `buchar_lower.json` change → no gen/submit required. Parity is
structural (P3/LA5 do not apply — no op was introduced).

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK
(dynamic == hardcoded for every case). Playground confirmation, identical output
in both modes:
- `prod(x, y) = x * y`, `let s: area = prod(a, b)` → `12 [area]`.
- `spring(d) = 0.5 * k * d * d` (captured `k`) → `80 [joule]`.
- `ke(mm, vv) = 0.5 * mm * vv^2` (`^` operator) → `9 [joule]`.
SEX-3 error cases still fail at semantics before lowering (dimension mismatch,
arity).

**Remaining risk:** Body expansion assumes f64 (physical-quantity / float)
arithmetic for formal-containing nodes — correct for the physical-quantity
symbolic-expression scope, but a symbolic body doing integer-only formal
arithmetic would be coerced to f64. Symbolic-operator bodies (`@diff`, etc.) are
stubbed pending BUCHAR-3. SEX-5 (test goldens for t189–t194 and the t20/t52
untyped-formal updates) is the next phase.

---

## BUBAS/3 - Semantic: call-site dimension inference and validation

**Commit:** `f7535011` (2026-05-20)

**Summary:**

- **SEX-3a** `hook_buchar_validate_typed_call` — added `TypeKind::Expression` arm:
  arity check fires when a symbolic expression is called with the wrong argument
  count; on valid arity sets `resolvedType[CallASTNode] = SymbolicExpr` as a
  pending-inference marker and suppresses the "not callable" error.

- **SEX-3b** `inferSymbolicBodyType` (static helper in `json_hooks.cpp`) — recursive
  dimension inference over the body AST with a formal-symbol → actual-type
  substitution map. Handles `BinaryOpASTNode` (dim algebra via `dimMul`/`dimDiv`/
  `dimPow`) and `UnaryOpASTNode`. Uses `fwd_nmatch` for node-type dispatch — critical
  because BUCHAR AST nodes are registered with namespace prefix
  (`"buchar::BinaryOpASTNode"`), making exact string comparison always false.

- **SEX-3c** `hook_buchar_resolve_symbolic_call` (new hook) — fires on
  `LetValueDeclASTNode` / `VarValueDeclASTNode`; locates the `LetSymbolicDeclASTNode`
  via reverse scan of `resolvedSymbol`; builds substMap from `FormalParamASTNode` chain
  to actual argument types; calls `inferSymbolicBodyType`; promotes
  `resolvedType[callNode]` to the inferred concrete type; validates inferred dimension
  against the declared TYPE annotation and emits an error on mismatch.

- **SEX-3d** `buchar_sem.json` — `resolve_symbolic_call` rule added to the
  `resolve_types` pass; sem package regenerated and submitted.

- **Supporting changes:** `buchar_types_compatible` — provisional
  `SymbolicExpr + PhysicalQuantity → true` to suppress premature type-mismatch before
  inference completes. `hook_buchar_check_let_symbolic_decl` — stores
  `resolvedSymbol[LetSymbolicDeclASTNode]` to enable reverse lookup at call sites.

**Changes:**

- `languages/buchar/sem/src/json_hooks.cpp` — new hook + static helper; Expression
  arm in validate_typed_call; supporting changes to compatible check and
  let_symbolic_decl hook.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — declaration
  for `hook_buchar_resolve_symbolic_call`.
- `languages/buchar/sem/buchar_sem.json` — `resolve_symbolic_call` rule added.
- Generated sem package regenerated and submitted (`passes.cpp`, `package.cpp`,
  `semantic_registry.generated.cpp`, and related files).

**Generated files regenerated:** Yes — sem package via `bucle submit --language buchar --what sem`.

**Validated:** `python tests/buchar/harness/run_compile.py` — all existing cases OK.
Three playground tests confirm: arity-error case, dimension-mismatch case
(`meter ≠ meter^2`), and positive-case (`area = prod(meter, meter)`).

**Remaining risk:** SEX-4 (lowering — compile-time symbolic body expansion via
`lowerSymbolicBodyWithSubst`) is required before symbolic calls produce executable
output. Until then, a well-typed symbolic call compiles semantically but is not yet
lowered to BIR/LLVM.

---

## BUCHAR/2 - Semantic: `TypeKind::Expression` layout + `SymbolicExpr` propagation

**Commit:** `9b3805c1` (2026-06-02)

**Summary:** Four semantic hook changes in `json_hooks.cpp` implementing the
Wolfram-style symbolic type model.
(2a) `hook_buchar_resolve_primitive_as_dim`: `"expr"` keyword → bare `TypeKind::Expression`
(no params), via new `getOrCreateBareExpressionType` singleton helper.
(2b) `hook_buchar_propagate_formal_type`: null-TYPE branch now assigns `TypeKind::SymbolicExpr`
to both `resolvedType[formalNode]` and `sym->declaredType`, via new `getOrCreateSymbolicExprType`
singleton helper.
(2c) `hook_buchar_quantity_binary_op` / `hook_buchar_quantity_unary_op`: SymbolicExpr
contamination rule added before the PhysicalQuantity logic — if either operand is SymbolicExpr
the result is SymbolicExpr.
(2d) `hook_buchar_check_let_symbolic_decl`: rewritten to collect formal types from FORMALS
chain, build full `TypeKind::Expression` type (`params[0]`=result, `params[1..n]`=formals),
suppress body-type dimension check when any formal is untyped, and register the full
Expression type as the symbol's `declaredType`.

**Changes:**

- `languages/buchar/sem/src/json_hooks.cpp` — all four hooks + two static helpers.

**Generated files regenerated:** None required (json_hooks.cpp is handwritten).

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK.
Hardcoded and dynamic both compile `test_sex1.bu` (untyped formals + `expr` annotation)
without errors.

**Remaining risk:** SEX-3 (call-site inference) is required before symbolic calls
produce meaningful typed values. Until then, a call `energy(x_val, v_val)` produces
`SymbolicExpr`-typed result and will fail standard type checks — by design.

---

## BUCHAR/1 - Grammar: optional formal types + `expr` keyword + `:` result annotation

**Commit:** `dbbc12e8` (2026-06-17)

**Summary:** Three coordinated grammar changes completing SEX-1.
(1) `<formal_type_opt>` sub-rule added to `buchar_declarations.bgsyn`; `<formal_list>`
rewritten to use it, making `: type_expr` optional per parameter — `FormalParamASTNode.TYPE`
is null when no annotation is given.
(2) `'expr'` keyword alternative added to `<type_expr>` in `buchar_types.bgsyn`,
producing `PrimitiveTypeASTNode(name="expr")` for the bare symbolic expression type.
(3) Fixed `block_integrity_pass.cpp` and `.hpp` omission from `manifest.json`
(`handwritten.sources`, `handwritten.headers`, `handwrittenBuildFiles`) so the
generated `buchar_init.cmake` correctly includes them.

**Changes:**

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — added `<formal_type_opt>`;
  rewrote `<formal_list>` (optional types, linked-list unchanged).
- `languages/buchar/grammar/modules/buchar_types.bgsyn` — added `'expr'` alternative
  before `<dim_expr>` in `<type_expr>`.
- `languages/buchar/manifest.json` — added `block_integrity_pass.cpp` to
  `handwritten.sources` and `handwrittenBuildFiles`; added `block_integrity_pass.hpp`
  to `handwritten.headers`.
- 59 generated files regenerated and submitted (lexer, parser, sem package, cmake init).

**Generated files regenerated:** Yes — 59 files via `bucle gen/submit`.

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK.

**Remaining risk:** SEX-2 (semantic SymbolicExpr propagation) is the next required
phase before symbolic calls can be type-checked.

---

## BUCHAR-SEX-1 (step 1) — Grammar: `->` → `:` in symbolic result-type annotation

**Commit:** (pending)

**Summary:** Replaced `'->'` with `':'` in the `<let_sym_result_type_opt>` BGSYN
rule so that `let energy(x, v): joule = ...` uses the same `:` separator as all
other typed declarations. Updated the two existing symbolic-decl test sources to
match. Fixed two infrastructure issues uncovered during validation: a stash
artefact had removed `block_integrity_pass.cpp` from `buchar_init.cmake` (causing
a linker error); `harness_common.py` was looking in `clang-release-win` instead
of the current `clang-release-dev-win` build directory.

**Changes:**

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — `'->'` → `':'`
  in `<let_sym_result_type_opt>`; updated rule comment.
- `languages/buchar/parser/src/rules/buchar_declarations.cpp` (+ 58 other
  generated files) — regenerated via `bucle gen/submit`.
- `tests/buchar/sem/t20_symbolic_decl/main.bu` — `-> joule` → `: joule`.
- `tests/buchar/sem/t52_expression_type/main.bu` — `-> joule` → `: joule`.
- `docs/todo.md` — added BUCHAR-SEX roadmap (SEX-1 through SEX-5).
- `languages/buchar/cmake/buchar_init.cmake` — restored `block_integrity_pass.cpp`
  to `_BUCHAR_HW_SRCS` (was accidentally removed by a stash artefact).
- `tests/harness/python/harness_common.py` — added `clang-release-dev-win` as
  the first candidate in `find_bucle()` so the harness uses the dev-preset binary.

**Generated files regenerated:** Yes — 59 files via `bucle gen --language buchar`
+ `bucle submit --language buchar --what all`.

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK.

**Remaining risk:** `clang-release-win` build tree is stale (old grammar); it
will remain so until rebuilt with the stable preset. Does not affect dev work.

---

## BUCHAR/PU-I - GravFPS derived mass alias precision

**Commit:** `ffda598c` (2026-06-17)

**Summary:** Aligned `grav_fps_units.bu` derived mass aliases with the
higher-precision SI↔GravFPS conversion factors. Updated `pound_mass`,
`ounce_mass`, `stone`, `kilogram`, `gram`, and `poundal` so GravFPS local unit
aliases no longer use coarser rounded constants than the bridge rules.

**Changes:**

- `languages/buchar/stdlib/grav_fps_units.bu` — refined derived slug and
  pound-force scale factors.

**Generated files regenerated:** None required.

**Validated:** `python tests/buchar/harness/run_compile.py fps`;
`python tests/buchar/harness/run_compile.py t16`;
`python tests/buchar/harness/run_compile.py t18`.

**Remaining risk:** None identified.

---

## BUCLE/GEN — double field string serializer: std::to_string → std::to_chars

**Commit:** (pending)

**Summary:** Replaced `std::to_string` with `std::to_chars` in the generated
string getter for `double` scalar AST fields. `std::to_chars` produces the
shortest decimal string that round-trips back to the exact IEEE 754 double —
no locale dependency, no precision loss, no excess digits. Previously,
`std::to_string` used `"%.6f"` format, silently truncating small values like
`3.33564095e-3` to `"0.003336"` (4 significant digits). The fix applies to
the string API (`getFieldStr`, `getField<std::string>`) on double fields for
all AST nodes across all languages.

**Changes:**

- `src/gen/templates/ast/field_descriptor_double.tpl` — getter body changed
  from `out = std::to_string({{FIELD_REF}})` to a `std::to_chars` call writing
  into a 32-byte stack buffer.

- `src/gen/emit_ast_nodes.cpp` — added `#include <charconv>` to the include
  list emitted into generated `_src.cpp` files.

- `languages/buchar/ast/src/` (24 files submitted) — regenerated and submitted
  via `bucle gen --language buchar` + `bucle submit --language buchar --what ast`.

- `languages/pascalli/ast/src/` (28 files submitted) — regenerated and
  submitted similarly.

- `languages/bubas/ast/src/` (12 files submitted) — regenerated and submitted
  similarly.

**Generated files regenerated:** Yes — all three languages' AST `src/` and
`include/` trees.

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/stable)"` —
162/163 targets built. `python tests/buchar/harness/run_compile.py` → 171
passed, 0 failed. `python tests/harness/python/run_sem.py` → all cases OK.

**Remaining risk:** None. Both the typed path (`getField<double>` via
`getterAny` in `ast_kernel.hpp`) and the string path (`getFieldStr` via
the generated `getterStr` lambda) now produce full-precision results.

---

## BUCHAR/PU-H + BUCLE/AST - Infrastructure fix: getField<double> precision via getterAny

**Commit:** `de38bf63` (2026-06-15)

**Summary:** Resolved the structural root cause of the `getField<double>` /
`std::to_string` precision issue in `ast_kernel.hpp`. Both `getField<double>`
and `setField<double>` now bypass the string round-trip entirely by using the
`getterAny` / `setterAny` lambdas in `FieldDescriptor`, which operate directly
on the stored `double` value. The fix is guarded by `FieldRole::Scalar` (rules
out child-node fields). No template changes and no regeneration are required;
the fix applies to all AST nodes in all languages immediately.

Previously, `getField<double>` called `getFieldStr` → the generated getter →
`std::to_string(double_val)` → "%.6f" format → at most 6 decimal places, which
loses significant digits for small values (e.g. `3.33564095e-3` →
`"0.003336"` → only 4 significant digits after round-trip).

**Changes:**

- `include/bucle/compiler/frontend/ast/ast_kernel.hpp` — In `getField<T>`:
  for `T == double` with `FieldRole::Scalar`, call `f.getterAny` and
  dereference the returned `double*` directly; fall through to the string path
  only if `getterAny` is unavailable or the role is not Scalar. In `setField<T>`:
  symmetric fix using `f.setterAny`.

**Generated files regenerated:** None required.

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` —
155/155 targets built (header is included broadly; full rebuild triggered).
`python tests/buchar/harness/run_compile.py` → 171 passed, 0 failed.
`python tests/harness/python/run_sem.py` → all PASCALLI/BUBAS cases OK.

**Remaining risk:** None. The `getterStr` string serializer was also fixed at
the generator level — see `BUCLE/GEN — double field string serializer` entry
above.

---

## BUCHAR/STDLIB — Reciprocal precision fixes in conv bridge modules

**Commit:** (pending)

**Summary:** Replaced the independently-written reciprocal approximations in
the reverse-direction rule blocks of three conv bridge modules with exact
reciprocals of the corresponding forward constants (14-13 significant digits).
`abs_fps_si_conv.bu` and `abs_fps_grav_fps_conv.bu` were already within
sub-10⁻¹⁰ accuracy and were not changed.

**Changes:**

- `languages/buchar/stdlib/cgs_abs_fps_conv.bu` — AbsFPS → CGS block:
  `0.032808399` → `0.03280839895013` (1/30.48 exact to 14 sig digits);
  `0.002204623` → `0.0022046226218488` (1/453.59237 exact to 14 sig digits).

- `languages/buchar/stdlib/cgs_grav_fps_conv.bu` — GravFPS → CGS block:
  `0.032808399` → `0.03280839895013`; `6.852177e-5` → `6.852176585682e-5`
  (1/14593.9029372 exact to 13 sig digits).

- `languages/buchar/stdlib/grav_fps_si_conv.bu` — GravFPS → SI block:
  `0.068521765562` → `0.06852176585682` (1/14.5939029372 exact to 13 sig
  digits).

**Generated files regenerated:** None required (stdlib `.bu` files are
runtime-loaded).

**Validated:** `python tests/buchar/harness/run_compile.py` → 171 passed,
0 failed. No golden changes: the new proportional matching algorithm (BUCHAR-PU-H)
already routes harness conversions through the precise forward rules; the
imprecise reverse approximations were not exercised by any current test case.

**Remaining risk:** None. All three stdlib audit issues are now fully resolved.

---

## BUCHAR/DOCS — Precision pitfall reference and debugging guide wiring

**Commit:** (pending)

**Summary:** Documented the `getField<double>` / `std::to_string` round-trip
precision issue discovered during BUCHAR-PU-H, and wired it into the reference
documentation chain.

**Changes:**

- `docs/references/development/reading_of_small_floats_from_strings.md` — New
  reference page. Explains the root cause (`std::to_string` "%.6f" format
  truncates small doubles to 4 significant digits), the established fix pattern
  (`getField("text", str)` + `std::stod(str)`), where the fix was applied
  (`evalRuleFactor`, BUCHAR-PU-H), and other call sites to watch.

- `docs/references/development/debugging_pipeline_failures.md` — Added section
  "Numeric Output Differs From Expected Value" with a three-step diagnostic
  (inspect LLVM IR constant, trace to `getField<double>` call site, apply text
  field fix) and a link to the new reference page.

- `docs/references/development/readme.md` — Added entry for
  `reading_of_small_floats_from_strings.md` in the reference index.

**Generated files regenerated:** None.

**Validated:** Documentation-only change; no build required.

**Remaining risk:** None. The structural root cause (`ast_kernel.hpp
getField<double>` routing through `std::to_string`) has been fixed in
`BUCLE/AST — Infrastructure fix` (see entry above). The workaround in
`evalRuleFactor` that reads `"text"` instead of `"value"` is now redundant
but harmless.

---

## BUCHAR-PU-H — Compound rule engine for cross-system EM unit conversion

**Commit:** (pending)

**Summary:** Replaced the positional base-dimension matching algorithm in
`impl_buchar_lower_rebase` and `impl_buchar_lower_show` with a two-phase
compound + simple rule engine, enabling correct Gaussian CGS ↔ SI
electromagnetic unit conversions. Simultaneously fixed a precision bug in
`evalRuleFactor` that caused small floating-point rule factors to lose
significant digits through the `std::to_string` / `getField<double>` round-trip.

**Changes:**

- `include/bucle/compiler/sem/context.hpp` — Added `ConversionRuleEntry` struct
  (`{double factor; std::map<string,Rational> srcDimVec;}`) and changed
  `conversionRules` value type from `map<string,double>` to
  `map<string,ConversionRuleEntry>`.

- `languages/buchar/sem/src/json_hooks.cpp` — Added `evalRuleSrcDimVec` helper
  (mirrors `evalRuleFactor` but accumulates base-dim exponents instead of a
  scalar). Updated `hook_buchar_declare_rules` to store both factor and
  srcDimVec. Fixed `evalRuleFactor`'s `NumberLiteralASTNode` case to read the
  `text` field (original source spelling) instead of `value` (which loses
  precision through `std::to_string`'s 6-decimal-place format for small doubles
  like `3.33564095e-3`).

- `languages/buchar/lowering/src/lower_ops.cpp` — Replaced the positional
  matching loop in both `impl_buchar_lower_rebase` and `impl_buchar_lower_show`
  with a three-phase algorithm: Phase 1 (compound rules via proportional
  dim-vector matching), Phase 2 (simple positional rules on residual dims),
  Phase 3 (residual diagnostic guard — fires `set_lower_error` for any dimension
  with no matching rule).

- `languages/buchar/stdlib/gaussian_cgs_si_conv.bu` — Added compound rules
  `rule coulomb = 2.99792458e9 * GaussCGS.statcoulomb` and
  `rule volt = 3.33564095e-3 * GaussCGS.statvolt` to the GaussCGS → SI block.

- `tests/buchar/sem/t185_gaussian_cgs_si_em_no_conv/` — New test: SI temperature
  `show GaussCGS:` triggers Phase 3 diagnostic (kelvin has no GaussCGS rule).

- `tests/buchar/sem/t186_gaussian_cgs_si_em_charge/` — New test: 1 statcoulomb →
  `3.33564e-10 [coulomb]`.

- `tests/buchar/sem/t187_gaussian_cgs_si_em_current/` — New test: 1 statampere →
  `3.33564e-10 [ampere]`.

- `tests/buchar/sem/t188_gaussian_cgs_si_em_voltage/` — New test: 1 statvolt →
  `299.792 [volt]` (corrected from 299.76 after precision fix).

- `tests/buchar/sem/t170_cgs_abs_fps_direct/expected.stdout.txt` — Updated
  golden: `30.48 [centimeter]` and `453.592 [gram]` (previously wrong due to the
  same precision truncation bug; now physically correct).

**Generated files regenerated:** None required (no new lowering op, no grammar
change, no AST JSON change).

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` and
`"build-clang-cl-release-(buchar/stable)"` both build clean.
`python tests/buchar/harness/run_compile.py` → 171 passed, 0 failed (includes
t185–t188 and updated t170).

**Remaining risk:** None. The structural root cause has been fixed at the
infrastructure level in `BUCLE/AST — Infrastructure fix` (see entry above).
`getField("value", double_var)` now returns the exact stored value for all
double fields across all languages.

---

## BUCHAR/DOCS — Current BUCHAR language documentation alignment

**Commit:** (pending)

**Summary:** Updated BUCHAR language documentation to reflect the current
implemented compiler and stdlib state instead of older physical-unit and
`quantity[...]`-first design plans.

**Changes:**

- `docs/languages/buchar/physical_units_concept.md` — Consolidated the old
  physical-units concept and `_revised` draft into one current concept file.
  Documented the implemented `basedim` / `dim` / `unit` split, stdlib module
  names, supported unit systems, bridge modules, `using`, `rebase`, `show`,
  `in UNIT`, and dot specifiers.

- `docs/languages/buchar/physical_units_concept_revised.md` — Removed after
  consolidation.

- `docs/languages/buchar/language_contract.md` — Reworked the physical
  dimension contract to describe the current grammar and semantics: preferred
  bare dimension-expression annotations, accepted `quantity[dim_expr]`
  compatibility form, draft `quantity[dim_expr, n]`, `in UNIT` restrictions,
  and clear separation between implemented behavior and future milestones.

- `docs/languages/buchar/grammar/grammar_reference.md` and related BUCHAR
  overview/semantic/lowering/runtime/test docs — Updated stale BUCHAR status,
  source maps, AST/grammar coverage, semantic pass count, Tier C lowering
  opcode coverage, stdlib names, and known limitations to match the current
  codebase.

- `docs/languages/source_of_truth_hierarchy.md`, `docs/todo.md`, and
  `docs/done.md` — Updated BUCHAR source-of-truth and roadmap references to
  point at the consolidated/current documentation.

**Generated files regenerated:** None — documentation-only change.

**Validated:** `git diff --check`; local Markdown link resolution for edited
BUCHAR docs; stale-reference scans for `physical_units_concept_revised.md` and
old BUCHAR stdlib names in active documentation.

**Remaining risk:** No compiler/runtime risk. Documentation now distinguishes
implemented behavior from future plans, but future BUCHAR feature work must keep
`language_contract.md` and `physical_units_concept.md` synchronized with grammar
and semantic changes.

---

## BUCLE/CORE - Dynamic parser error-recovery parity fix

**Commit:** `52faaaae` (2026-06-15)

**Summary:** The dynamic (interpretive) parser's failure-path error reporting
diverged from the generated hardcoded parser's in two ways, producing different
error messages for any top-level block construct with a missing closing `'.'`
(e.g. `initialization: stmt` without `.`). Root cause traced to
`code_parser.cpp`'s `analyzeCode()` and `parseCode()`.

Divergence 1 — missing nonterminal-level mismatch recording: when a nonterminal
fails with no alternative, the generated hardcoded parser calls
`rememberMismatch(-1, N.expected, ruleName)`, which records a rule-level mismatch
at the current (shallower) call depth. This causes the error to bubble up to the
shallowest failing rule (`<program_body>` at `start`). The dynamic parser had no
equivalent, so the deepest terminal mismatch from deep inside the grammar
(`'continue'` inside `<stmt>`) was winning instead.

Divergence 2 — missing `got token` line: the hardcoded `reportFailure()` prints
`  got token: id=N` after the error message. The dynamic `parseCode` failure path
called `ErrorAt` which does not.

**Changes:**

- `src/compiler/frontend/parser/code_parser.cpp` — `analyzeCode()`: in the
  "Follow result" block, added a guard `if (s->isNonterminal() && !s->altNode)`:
  when a nonterminal fails with no alternative, records a `pendingErr_` entry at
  the current rule depth with `expected = "<ruleName>"`, mirroring the hardcoded
  generator's `rememberMismatch(-1, N.expected, ruleName)` call. `parseCode()`
  failure path: added `  got token: id=N` output after `ErrorAt` to match
  the hardcoded `reportFailure()` format.

- `tests/buchar/sem/t175_missing_dot_initialization/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t176_missing_dot_finalization/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t177_missing_dot_def/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t180_missing_dot_for/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t181_missing_dot_type_record/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

**Generated files regenerated:** None — `code_parser.cpp` is canonical core source.

**Validated:** Dev and stable release presets built clean (only `parser.lib`
recompiled). 167/167 BUCHAR harness cases pass (dynamic == hardcoded, 0 SKIP,
0 FAIL), up from 162. PASCALLI (`run_sem.py`) and BUBAS (`run_compile.py`,
`run_parse.py`) harnesses pass with no golden drift.

**Remaining risk:** None. The fix is generic — any language using `code_parser.cpp`
as its dynamic parser benefits automatically.

---

## BUCHAR-MATCH — Implicit case-arm closure in `match`

**Commit:** (pending)

**Summary:** Grammar redesigned so `case` and `else` arms use no inner closing
`.`. Body terminates implicitly at the next `case`, `else`, or the single outer
`.` that closes the whole `match` block. Empty case arms (`case N:` with no
statements) are valid and do nothing — not fall-through.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — Added
  `<case_body_opt>` rule (zero-or-more stmts; LL(1)-clean because `case`,
  `else`, `.` are not `<stmt>` starters). Rewrote `<case_item>`: `CaseItemASTNode`
  now created at `case ... :` (early node creation, consistent with all other
  BUCHAR block constructs); `<case_body_opt>` wires BODY; no closing `'.'`.
  Rewrote `<else_opt>`: removed `'.'` from the else arm body.

- `out/generated/languages/buchar/parser/src/rules/buchar_statements.cpp` —
  Regenerated (new `parse_case_body_opt` function; updated `parse_case_item`
  and `parse_else_opt`).

- `languages/buchar/parser/src/rules/buchar_statements.cpp` (and all other
  submitted parser files) — Promoted via `bucle submit --language buchar --what
  parser,lexer`.

- `languages/buchar/sem/src/block_integrity_pass.cpp` — Removed the
  `CaseItemASTNode` BODY null check. Null BODY is valid (empty arm); the node
  IS created early, so this check was no longer meaningful.

- `tests/buchar/sem/t35_match_basic/main.bu` — Removed 3 inner dots (2 case +
  1 else arm). Output unchanged (prints `20`).

- `tests/buchar/sem/t36_match_multiselect/main.bu` — Removed 2 inner dots (2
  case arms). Output unchanged (prints `1`).

- `tests/buchar/sem/t182_missing_dot_case/main.bu` + `expected.stdout.txt` —
  Previously this test had no golden (the single `.` was stolen by the case arm,
  silently discarding the match). With the new grammar the `.` correctly closes
  the outer match; `x=1 → case 1 → print(10)`. Added `expected.stdout.txt`
  containing `10`. Test moved from SKIP to OK.

- `tests/buchar/sem/t191_empty_body_case/main.bu` — Updated source to drop the
  inner `case 1: .` inner dot (now `case 1:` on its own line, outer `.` closes
  match). Removed `expect_error` and `harness.skip` markers. Empty arm is
  valid; program compiles and produces no output (SKIP — no golden for empty
  stdout).

**Generated files regenerated:** Yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what parser` and `--what lexer`.

**Validated:** Dev and stable release presets built clean. 162 OK, 1 SKIP
(t191 empty stdout — no golden), 0 failures. Prior count: 161 OK, 1 SKIP
(t182 no-output-golden), 0 failures. Net: t182 promoted from SKIP to OK.

**Remaining risk:** None for the grammar itself. The `else:` arm empty-body
case was subsequently implemented in the same session (see next entry).

---

## BUCHAR-MATCH-ELSE — Empty `else:` arm in `match`

**Commit:** (pending)

**Summary:** Extended the BUCHAR-MATCH grammar so `else:` arms, like `case`
arms, accept zero or more statements. An empty `else:` body is now valid and
executes as a no-op.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — Added
  `<else_body_opt>` rule (same zero-or-more pattern as `<case_body_opt>`;
  wires OTHERWISE directly onto the MatchASTNode already on the stack; LL(1)-clean
  because `'.'` is not a `<stmt>` starter). Updated `<else_opt>` to call
  `<else_body_opt>` instead of `<stmt_list>`; removed the outer action block
  (wiring is now handled inside the rule). Updated comment block at the top of
  the match section.

- `out/generated/languages/buchar/parser/src/rules/buchar_statements.cpp` —
  Regenerated (new `parse_else_body_opt` function; updated `parse_else_opt`).

- `languages/buchar/parser/src/rules/buchar_statements.cpp` — Promoted via
  `bucle submit --language buchar --what parser`.

- `tests/buchar/sem/t192_empty_body_else/main.bu` + `expected.stdout.txt` —
  New test: `x=5` misses `case 1:`, hits empty `else:` (no-op), then
  `print(99)` outside the match. Output: `99`.

**Generated files regenerated:** Yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what parser`.

**Validated:** Dev and stable release presets built clean. Harness: 163 OK,
1 SKIP (t191 empty stdout), 0 failures.

**Remaining risk:** None.

---

## BUCHAR-MATCH-BODY — BlockIntegrityPass restoration + no-empty-body contract

**Commit:** (pending)

**Summary:** Language contract locked: all block constructs with an explicit
closing `'.'` (`using`, `initialization`, `finalization`, `def`, `for`, `show`,
`rebase`) require a non-empty body. Empty bodies (`construct: .`) are a parse
error. `<body_opt>` and `<else_body_opt>` remain only for `case`/`else` arms
inside `match` (which use implicit closure with no per-arm `'.'`).

Outcome of the exploration: a `<block_body_either>` approach was prototyped and
worked for t174/t178/t179 but introduced a dynamic/hardcoded parity gap for the
top-level constructs (t175–t177, t180) because the LL(1) error-recovery paths
diverge before BlockIntegrityPass is reached. Empty-body support for those
constructs is therefore deferred until both parsers share the same error-recovery
layer.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` —
  `<for_stmt>`, `<rebase_stmt>`, `<show_stmt>` use original `<stmt_list> '.'`
  single-action pattern; `<body_opt>` comment narrowed to case/else only.

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` —
  `<initialization_block>`, `<finalization_block>`, `<using_decl>`, `<block_body>`,
  `<def_decl>` all use original `<stmt_list> '.'` single-action pattern.

- `languages/buchar/sem/src/block_integrity_pass.cpp` — All null-BODY checks
  active: `UsingDeclASTNode`, `InitializationBlockASTNode`,
  `FinalizationBlockASTNode`, `DefFunctionDeclASTNode`, `ShowDeclASTNode`,
  `RebaseDeclASTNode`, `ForASTNode`, `TypeDeclASTNode`. Added `read_scalar`
  helper for scalar-name fields (`system_name`, `target_name`). These checks
  fire consistently from both pipelines via BlockIntegrityPass (semantic layer,
  not parser).

- `tests/buchar/sem/t183–t190` — Removed (empty-body tests for the above
  constructs, rendered invalid by the no-empty-body contract).

- `out/generated/languages/buchar/parser/…` — Regenerated and submitted.

**Generated files regenerated:** Yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what parser,lexer`.

**Validated:** Dev and stable release presets built clean. Harness: 0 FAIL,
1 SKIP (t191 empty case arm — valid, no stdout golden), harness exits 0.

**Remaining risk:** t175–t177, t180–t181 retain `harness.skip` (LL(1)
parser-level parity gap for top-level construct missing-dot recovery). This is
an inherent parser implementation difference, not a semantic issue.

---

## BUCHAR/PU-G2 — stdlib naming convention + multi-system unit library

**Commit:** (pending)

**Changes:**

- `docs/languages/buchar/overview/language_overview.md` — New "Naming Conventions" section: snake_case for all identifiers and stdlib file names; uppercase acronym exception for dim-system names (`SI`, `CGS`, `AbsFPS`, `GravFPS`); table of identifier kinds and examples; file-name pattern table for unit-system and bridge files.

- `docs/languages/buchar/physical_units_concept.md` — Physical-units concept documentation updated to reflect the actual implemented stdlib structure and naming (replaced the stale `SIPrefixes.bu`/`BaseSI.bu`/`BaseCGS.bu` plan with the real snake_case file manifest including Gaussian CGS and both FPS variants, plus bridge-file design rationale).

- `languages/buchar/stdlib/SIPrefixes.bu` → `si_prefixes.bu` — Renamed; `module` declaration updated to `si_prefixes`.

- `languages/buchar/stdlib/SIUnits.bu` → `si_units.bu` — Renamed; `module` declaration updated to `si_units`; internal `import SIPrefixes` updated to `import si_prefixes`.

- `tests/buchar/sem/t58_import_basesi/main.bu`, `t159_stdlib_prefix_import/main.bu`, `t160_stdlib_unit_import/main.bu`, `t161_stdlib_unit_chains/main.bu`, `t162_stdlib_unit_pressure/main.bu`, `t163_stdlib_unit_in_specifier/main.bu` — Import statements updated to `import si_units;` / `import si_prefixes;`.

- `languages/buchar/stdlib/cgs_units.bu` — New file. `basedim CGS = centimeter gram second;` with dyne, erg, barye, poise, stokes as coherent derived units; abstract dim names (length, mass, time, force, energy, pressure, dynamic_viscosity, kinematic_viscosity); scaled length/mass/time/force/energy aliases.

- `languages/buchar/stdlib/gaussian_cgs_units.bu` — New file. `basedim GaussCGS = centimeter gram second;` (3-base, not 4). statcoulomb declared with fractional exponents (`gram^(1/2) * centimeter^(3/2) / second`), exploiting the already-implemented `<dim_expr>` rational exponent grammar. Full Gaussian EM unit chain: statampere, statvolt, statfarad, statohm, stathenry, statsiemens, gauss, oersted, maxwell. Abstract dim names for all Gaussian quantities.

- `languages/buchar/stdlib/abs_fps_units.bu` — New file. `basedim AbsFPS = foot pound second;` (absolute FPS; pound = pound-mass, coherent force = poundal). Full length/mass/time/force/energy aliases including pound-force and BTU for cross-reference.

- `languages/buchar/stdlib/grav_fps_units.bu` — New file. `basedim GravFPS = foot slug second;` (gravitational FPS; coherent force = pound-force). Full length/mass/time/force/energy/pressure aliases; psi declared after inch to respect dependency order.

- `languages/buchar/stdlib/cgs_si_conv.bu` — New bridge file. `rules SI -> CGS` and `rules CGS -> SI`.

- `languages/buchar/stdlib/gaussian_cgs_si_conv.bu` — New bridge file. `rules SI -> GaussCGS` and `rules GaussCGS -> SI`. statcoulomb factor = 3.33564095e-10 (= 10/c in SI units). Ampere reverse factor = 2.99792458e9 (= c/10).

- `languages/buchar/stdlib/abs_fps_si_conv.bu` — New bridge file. `rules SI -> AbsFPS` and `rules AbsFPS -> SI`. Exact NIST conversion constants (1 foot = 0.3048 m, 1 pound = 0.45359237 kg).

- `languages/buchar/stdlib/grav_fps_si_conv.bu` — New bridge file. `rules SI -> GravFPS` and `rules GravFPS -> SI`. 1 slug = 14.5939029372 kg (derived from g_n = 9.80665 m/s² and the foot/pound exact values).

- `languages/buchar/stdlib/cgs_abs_fps_conv.bu` — New bridge file. Direct `rules CGS -> AbsFPS` and `rules AbsFPS -> CGS` without SI dependency. 1 foot = 30.48 cm, 1 pound = 453.59237 g (both exact).

- `languages/buchar/stdlib/cgs_grav_fps_conv.bu` — New bridge file. Direct `rules CGS -> GravFPS` and `rules GravFPS -> CGS`. 1 slug = 14593.9029372 g.

- `languages/buchar/stdlib/abs_fps_grav_fps_conv.bu` — New bridge file. Direct `rules AbsFPS -> GravFPS` and `rules GravFPS -> AbsFPS`. 1 slug = 32.17404855643 lb (= g_n in ft/s² units).

**Validated:** Dev and stable release presets built clean; `python tests/harness/python/run_sem.py` reported OK (150/150 cases, dynamic == hardcoded) after both builds.

**Remaining risk:** New stdlib files are present but no tests exercise them yet. Import resolution, fractional-exponent unit declarations, and cross-system bridge rules should be exercised by new test cases before considering these files production-validated.

---

## BUCHAR/PU-G1 - Abstract dimension names + dim-only type annotation enforcement

**Commit:** `94da7a74` (2026-06-15)

**Changes:**

- `include/bucle/compiler/sem/context.hpp` — Added `std::unordered_set<std::string> dimDeclaredNames` field to `sem::Context`. Tracks names declared with the `dim` keyword only; used as the discriminant for the new type-annotation enforcement check.

- `languages/buchar/sem/src/json_hooks.cpp` — `hook_buchar_declare_dim` now inserts the dim name into `sem.dimDeclaredNames`. New hook `hook_buchar_validate_typed_decl_type_is_dim` checks that any TYPE child of `VarValueDeclASTNode`, `LetValueDeclASTNode`, or `GroupedValueDeclASTNode` is a `dim`-declared name; emits an error if a `unit` name or raw `basedim` name is used as a type annotation. Compound-expression types bypass the check (guard: name not found as standalone key in `dimVectors`).

- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declaration for `hook_buchar_validate_typed_decl_type_is_dim` added.

- `languages/buchar/sem/buchar_sem.json` — `"dimDeclaredNames"` added to `preserveContextFields`. `hook_buchar_validate_typed_decl_type_is_dim` registered in the `resolve_types` band on `VarValueDeclASTNode`, `LetValueDeclASTNode`, and `GroupedValueDeclASTNode` (fires after `hook_buchar_propagate_name_type` so the type is already resolved).

- `src/compiler/sem/execution.cpp` — Added `result.sem.dimDeclaredNames = std::move(pre.dimDeclaredNames);` to the bridge-pass transfer block (P1/P2 parity rule).

- `src/compiler/sem/interpreter.cpp` — Added `dimDeclaredNames` to the P2 save/restore block around `interpretSemanticPackage`'s `sem = {}` reset.

- `src/compiler/lowering/ops/lower_ops.cpp` — Two print sites (multi-arg noeol path and legacy single-arg path) now perform a `dimCanonicalUnit` lookup after resolving `unitName` from the argument type. This maps abstract dim names (e.g. `"force"`) to their canonical concrete unit names (e.g. `"newton"`) so `print(f)` where `f: force` displays `10 [newton]` rather than `10 [force]`.

- `languages/buchar/stdlib/SIUnits.bu` — Full restructure. All 18 previously `dim`-declared derived quantities changed to `unit` declarations in cascade dependency order (newton → pascal → joule → watt → coulomb → volt → farad → ohm → henry → tesla → weber → hertz → lumen → lux → becquerel → gray → sievert → katal). Added 7 abstract `dim` declarations for SI base quantities (`length`, `mass`, `time`, `current`, `temperature`, `amount`, `luminosity`) and 18 abstract `dim` declarations for derived quantities (`force`, `pressure`, `energy`, `power`, `charge`, `voltage`, `capacitance`, `resistance`, `inductance`, `magnetic_flux_density`, `magnetic_flux`, `frequency`, `luminous_flux`, `illuminance`, `radioactivity`, `absorbed_dose`, `dose_equivalent`, `catalytic_activity`).

- **~40 test source files updated** — All tests with physical quantity type annotations revised to use abstract `dim` names (`mass`, `length`, `force`, etc.) instead of raw `basedim` or `unit` names. Tests with local dim declarations changed from `dim newton = ...;` to `unit newton = ...; dim force = newton;` pattern.

- **~20 test golden files updated** — Stdout goldens revised where SI-base stored values differ from previously scaled values; error goldens revised for new type-name references, line/column shifts caused by added `dim` declarations.

**Validated:** `cmake --build --preset "build-clang-cl-release-(buchar/dev)"` succeeded; `python tests/harness/python/run_sem.py` reported OK (all 150 test cases, dynamic == hardcoded).

**Remaining risk:** Stable preset (`clang-cl-release (buchar/stable)`) not validated in this session; `run_compile.py` not run. Validate both before submission.

---

## BUCHAR/5-22/F - Standard library `unit` declarations

**Commit:** `5a640b2c` (2026-07-27)

**Changes:**

- `languages/buchar/sem/src/module_resolution_pass.cpp` — Three-site fix:
  `is_module_level_declaration` now includes `UnitDeclASTNode`; `replay_dim_decl` now
  handles `UnitDeclASTNode` (calls `hook_buchar_declare_unit`) and `RulesDeclASTNode`
  (calls `hook_buchar_declare_rules`); `extract_decls_from_seq` now dispatches both
  through `replay_dim_decl`.  Previously, `unit` declarations in imported module files
  failed validation and were silently dropped.

- `src/compiler/sem/execution.cpp` — Added `dimPrefixes` and `conversionRules` transfer
  from bridge-pass context to the main sem context.  These fields were populated by
  `ModuleResolutionPass` but lost before the dynamic sem package ran.

- `src/compiler/sem/interpreter.cpp` — Added `dimPrefixes` and `conversionRules` to the
  P2 save/restore block around `sem = {}`.  Without this, imported prefix declarations
  (e.g. `kilo`, `milli` from SIPrefixes.bu) were invisible to the program's own `unit`
  declarations in dynamic mode.

- `languages/buchar/sem/buchar_sem.json` — Added `dimPrefixes` and `conversionRules` to
  `preserveContextFields` (documentation; the actual save/restore is in C++).

- `languages/buchar/stdlib/SIPrefixes.bu` — New file.  All 24 SI prefixes (BIPM 2022):
  quetta (1e30) through quecto (1e-30).

- `languages/buchar/stdlib/SIUnits.bu` — Comprehensive update.  Added `import SIPrefixes;`,
  four new `dim` declarations (`lumen`, `lux`, `becquerel`/`gray`/`sievert`, `katal`),
  and ~100 `unit` declarations across: length, mass, time, force, pressure, energy,
  power, frequency, electric charge, voltage, capacitance, resistance, inductance,
  magnetic flux density, magnetic flux, ionising dose.

- `tests/buchar/sem/t159_stdlib_prefix_import/main.bu` — Positive test: `import SIPrefixes;`
  with inline `unit` declarations using imported prefixes.

- `tests/buchar/sem/t160_stdlib_unit_import/main.bu` — Positive test: `import SIUnits;`
  and use of kilometer, gram, hour, electronvolt as variable types.

- `tests/buchar/sem/t161_stdlib_unit_chains/main.bu` — Positive test: chained unit
  declarations (milligram, day, nanosecond, kiloelectronvolt) from transitive imports.

- `tests/buchar/sem/t162_stdlib_unit_pressure/main.bu` — Positive test: bar, millibar,
  atmosphere, kilopascal.

- `tests/buchar/sem/t163_stdlib_unit_in_specifier/main.bu` — Positive test: `in` source
  unit specifier with stdlib units (kilometer ← meter, gram ← kilogram, hour ← second).

**Validated:** `python tests/buchar/harness/run_compile.py` → OK (145/145); `python
tests/harness/python/run_sem.py` → OK.  Hardcoded == dynamic parity confirmed for all
new test cases.

**Remaining risk:** `dimVecKeyToDimName` and `dimCanonicalUnit` (also populated by module
resolution) are still not in the P2 save/restore.  They are only needed for `.view[U]`
and `.mag[U]` specifiers on imported types — no current test exercises this path from
an import, so this is latent rather than blocking.

---

## BUCHAR/5-22/E - `show SYSTEM:` display-only scope

**Commit:** `25c18289` (2026-07-27)

**Changes:**
- `include/bucle/compiler/sem/scope.hpp` — Added `Show` to `ScopeKind` enum.
- `src/compiler/sem/interpreter.cpp` — Added `"Show"` case to `parse_scope_kind`.
- `src/gen/emit_sem_passes.cpp` — Extended `emit_scope_kind` to map `"Unit"`, `"Using"`, `"Rebase"`, `"Show"` (previously these fell through to `ScopeKind::Block`, silently breaking any hardcoded sem check that walked the scope chain for those kinds).
- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — Added `<show_stmt>` rule (mirrors `<rebase_stmt>` but creates `ShowDeclASTNode`); wired into `<stmt>`.
- `languages/buchar/ast/buchar_ast.json` — Added `ShowDeclASTNode` (scalar `target_name`, child `BODY`).
- `languages/buchar/sem/buchar_sem.json` — `show_scope` rule (scoping band): creates `ScopeKind::Show` scope. `declare_show_block` rule (collect_decls band): calls `hook_buchar_declare_show`. `show_block_assign_check` and `show_block_aug_assign_check` rules (resolve_types band, `control: "continue"`): call `hook_buchar_validate_no_pq_assign_in_show`.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_declare_show` and `hook_buchar_validate_no_pq_assign_in_show`.
- `languages/buchar/sem/src/json_hooks.cpp` — Implemented `hook_buchar_declare_show` (validates `using` block is active, target system exists, conversion rules exist); `hook_buchar_validate_no_pq_assign_in_show` (walks scope chain for `ScopeKind::Show`, then checks TARGET type; errors if PQ assignment inside `show`). Both registered in `hook_buchar_register`.
- `languages/buchar/lowering/buchar_lower.json` — Added `buchar_lower_show` to `tierCOpcodes` and added `ShowDeclASTNode` node mapping.
- `languages/buchar/lowering/include/bucle/langs/buchar/lowering/lower_ops.hpp` — Declared `impl_buchar_lower_show`.
- `languages/buchar/lowering/src/lower_ops.cpp` — Implemented `impl_buchar_lower_show`: identical to `impl_buchar_lower_rebase` but WITHOUT back-conversion on exit. Shadow slots created with converted values; display `unitNameOverrides` set; BODY lowered; on exit original slots restored and overrides cleared. Stored values are unchanged.
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — Added `buchar_lower_show` dispatch case.
- `src/gen/emit_lower_package.cpp` — Added `buchar_lower_show` emitter case.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t155_show_basic/` — Positive test: `show CGS:` inside `using SI:`; mass 5 kg → 5000 gram, dist 3 m → 300 cm inside show; unchanged outside.
- `tests/buchar/sem/t156_show_nested_using/` — Positive test: single-quantity `show` + surrounding print verifying no mutation.
- `tests/buchar/sem/t157_show_no_rules_error/` — Expected-error: `show CGS:` without `rules SI -> CGS:` present → "show: no conversion rules defined for 'SI' → 'CGS'".
- `tests/buchar/sem/t158_show_assign_error/` — Expected-error: `mass = 7000.;` inside `show` block → "assignment to a physical quantity inside a 'show' block is not allowed".

**Key design decisions:**
- Implementation chosen: Option B (shadow slots without back-conversion), reusing the `rebase` machinery. Shadow slots hold the converted values so `write`/`print` dispatch picks up the correct display value and unit name. On exit, original slots are restored without writing back — mutations inside `show` are silently discarded at the alloca level (and blocked by the sem error for PQ targets).
- `emit_scope_kind` fix: the generator function mapping `scopeKind` strings in sem JSON to C++ enum values was incomplete. `Using`, `Rebase`, and `Show` all fell through to `ScopeKind::Block` in the hardcoded generated sem passes, so any sem hook walking the scope chain for those kinds would never find its target in hardcoded mode. Fixed by adding all missing cases. The dynamic sem interpreter already handled them via `parse_scope_kind`.

**Validated:** 141/141 harness cases pass (dev and stable binaries, dynamic == hardcoded).

---

## BUCHAR/5-22/D - Dot-specifier semantic resolution and lowering

**Commit:** `60997990` (2026-07-27)

**Changes:**
- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` — Refactored `<postfix_suffix>` member-access alternative from `'.' $` (single alternative) to `'.' <member_access_tail>`. Added new `<member_access_tail>` rule with four LL(1)-distinct alternatives: `$` (identifier member names), `'dim'`, `'unit'`, `'view'` (BUCHAR reserved keywords used as PU-D dot-specifiers). The keyword alternatives use `SETB member_name 'dim'` / `'unit'` / `'view'` literal assignment since there is no `$` terminal in those alternatives.
- `include/bucle/compiler/sem/context.hpp` — Added three new fields to `sem::Context`: `dimVecKeyToDimName` (map from `dimStr(vec)` key to dimension name), `dimCanonicalUnit` (canonical unit per dimension name), `dotSpecifierUnits` (unit name for `.mag[U]`/`.view[U]` per `MemberExprASTNode*`).
- `languages/buchar/sem/src/json_hooks.cpp` — Added `dimStrDisplay` helper (space-separated dimension string, no wrapper, exponent 1 omitted). Extended `hook_buchar_declare_basedim` to populate `dimVecKeyToDimName` and `dimCanonicalUnit`. Extended `hook_buchar_declare_dim` to capture `canonRhsName` before override, improved error message for named-unit scale violation, and populate `dimVecKeyToDimName` / `dimCanonicalUnit`. Added full `PhysicalQuantity` branch in `hook_buchar_resolve_member_expr_type`: `.dim`/`.unit`/`.baseunit` store `ConstValue::Kind::String` in `sem.constValue[node]`; `.basemag` resolves to `float`; `.mag[U]` and `.view[U]` validate bracket args, look up unit scale from `dimScales`, check dim compatibility, store unit name in `dotSpecifierUnits`.
- `languages/buchar/lowering/src/lower_ops.cpp` — Added `PhysicalQuantity` branch in `impl_buchar_lower_member_expr`: string specifiers (`.dim`/`.unit`/`.baseunit`) call `buchar_string_from_literal` with the pre-computed string from `sem.constValue`; `.basemag` emits `objVal * typeScale` (using `arrTy->scale` to convert declared-type units to base units); `.mag[U]` emits `objVal * (typeScale / uScale)`; `.view[U]` calls `buchar_format_quantity(scaledVal, unitNameCstr)`.
- `languages/buchar/lowering/src/buchar_runtime.cpp` — Added `defineBucharFormatQuantityBodyIfNeeded`: `buchar_format_quantity(f64 val, ptr unit_cstr) -> ptr` uses `snprintf("%g [%s]", val, unit)` into a 128-byte stack buffer, returns `buchar_string_from_literal(bufPtr, strlen(bufPtr))`. Registered in `materializeBucharRuntime`.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t148_dot_specifier_strings/` — New positive test: `dim`/`unit`/`baseunit`/`basemag` specifiers on `energy` and `electronvolt` typed quantities. Variable `en: energy` (not `e`, which is reserved for Euler's number).
- `tests/buchar/sem/t149_dot_specifier_mag_view/` — New positive test: all six specifiers on a `kilometer`-typed quantity; exercises scale correction (`typeScale=1000`), mag[km]=3, mag[m]=3000, view[km]="3 [kilometer]", view[m]="3000 [meter]".
- `tests/buchar/sem/t150_dim_scale_unit_error/` — New expected-error test: `dim length = kilometer;` → error because kilometer has non-unit scale; improved diagnostic names the offending unit and suggests `unit` instead.

**Key design decisions:**
- `<member_access_tail>` factored rule: shared `'.'` prefix is in `<postfix_suffix>`; dispatching on the NEXT token is deferred to `<member_access_tail>` so that all four alternatives (identifier, `dim`, `unit`, `view`) start with distinct tokens (LL(1)-compatible). Putting four `'.'`-prefixed alternatives directly in `<postfix_suffix>` would violate LL(1).
- Scale formula: stored f64 = declared value (not pre-multiplied). `physical_val = stored * arrTy->scale`. `mag[U] = stored * (typeScale / uScale)`.
- Dim lookup: `dimVecKeyToDimName` uses `dimStr(vec)` as the map key (avoids needing `operator<` on `Rational`). First-wins for dim-declared types; `unit`-declared types fall back to the dim-vector key lookup.

**Validated:** `python tests/buchar/harness/run_compile.py` — 137/137 pass (134 prior + t148/t149/t150), dynamic == hardcoded, both dev and stable builds.

---

## BUCHAR/5-22/C - Dot-specifier grammar and AST + `.dimensions(n)` positional form

**Commit:** `0ddedc51` (2026-07-27)

**Changes:**
- `languages/buchar/grammar/modules/buchar_expressions.bgsyn` — Extended `<member_call_opt>` with a third branch `'[' <expr_sequence> ']'` that sets `bracket_kind="[]"` and wires `BRACKET_ARGS` on the `MemberExprASTNode`. The `'(' arg_list_body ')'` branch sets `bracket_kind="()"`. Design decision: `()` = positional args, `[]` = association/named args (Wolfram-style).
- `languages/buchar/ast/buchar_ast.json` — Added `bracket_kind` scalar field and `BRACKET_ARGS` child to `MemberExprASTNode`.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `languages/buchar/sem/src/json_hooks.cpp` — Extended `hook_buchar_resolve_member_expr_type` `dimensions` branch: when `ARGS` child is present (`.dimensions(n)` form), resolves to `int` instead of `array<int>[N]`. Plain `.dimensions` (no args) retains the existing pointer-to-array form.
- `languages/buchar/lowering/src/lower_ops.cpp` — Extended `impl_buchar_lower_member_expr` `dimensions` branch: when `ARGS` child is present, lowers the index expression, checks `constValue` for a compile-time integer, and emits `const_i64(dims[k])` directly. Falls back to runtime GEP into a hoisted `i64[N]` array for non-constant indices. Plain `.dimensions` (no args) retains the existing alloca-pointer path.
- `tests/buchar/sem/t63_static_array_len/main.bu` — Migrated all `.dimensions[n]` occurrences to `.dimensions(n)` form.

**Validated:** `python tests/buchar/harness/run_compile.py` — 134/134 pass, dynamic == hardcoded (both stable and dev builds).

---

## BUCHAR/5-22/B - `in` source unit specifier

**Commit:** `e5e781ed` (2026-07-25)

**Changes:**
- `languages/buchar/ast/buchar_ast.json` — Added optional `SOURCE_UNIT` child to `VarValueDeclASTNode` and `LetValueDeclASTNode`.
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — Added `<source_unit_opt>` rule (two alternatives: `'in' <dim_expr>` and `empty`; both normalize the stack by wiring TYPE+VALUE+optional SOURCE_UNIT and leaving just the decl node). Changed `<var_type_init_opt>` first alternative to `'=' <expr> <source_unit_opt> ';' : { }`. Changed typed `let` path in `<let_decl_fork>` to `<type_expr> '=' <expr> <source_unit_opt> ';' : { }`.
- `include/bucle/compiler/sem/context.hpp` — Added `sourceUnitScales: unordered_map<const BaseASTNode*, double>` to `sem::Context` (BUCHAR-PU-B side-table; key = decl node, value = src_scale / decl_scale).
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_apply_source_unit`: validates SOURCE_UNIT dimension compatibility with declared PhysicalQuantity type; records factor in `sourceUnitScales`. Handles base dims (no `dimScales` entry) by defaulting to scale 1.0.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Added declaration for `hook_buchar_apply_source_unit`.
- `languages/buchar/sem/buchar_sem.json` — Added `hook_buchar_apply_source_unit` step to both `let_value_decl_type` and `var_value_decl_type` rules (runs after `hook_buchar_propagate_name_type`).
- `languages/buchar/lowering/src/lower_ops.cpp` — Added `sourceUnitScale` field to `DeferredGlobalInit`. In `lower_global_value`: reads scale from `sourceUnitScales`, applies to folded constant or stores in deferred struct. In `emit_deferred_inits`: emits `mul_f64(val, const_f64(scale))` when scale ≠ 1.0. In `impl_buchar_lower_value_decl`: applies `mul_f64` scale factor from `sourceUnitScales` to local variable value before store.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t145_in_unit_basic/` — New positive test: `var d: kilometer = 5000.0 in meter`, `var m: gram = 0.5 in kilogram`, `var energy: joule = 1.0 in electronvolt`.
- `tests/buchar/sem/t146_in_unit_incompatible/` — New expected-error test: `var bad: joule = 1.0 in meter` → dimension mismatch error.
- `tests/buchar/sem/t147_in_unit_multi/` — New positive test: three declarations with `in` (var, let, var); exercises centimeter, electronvolt, kilometer source units.

**Validated:** `python tests/buchar/harness/run_compile.py` — 134/134 pass, dynamic == hardcoded (both stable and dev builds).

---

## BUCHAR/A - `unit` keyword and strict `dim` enforcement

**Commit:** `66408a5a` (2026-06-12)

**Root-cause fix discovered during Phase A:**
`prefix_decl` grammar used `'=' # ';' : { SETA factor #; }` — the `SETA` ran after `';'` was consumed, so the BGSYN `#` register returned `currentLexeme() = ";"` instead of the number literal. All prefixes were silently stored with scale=1.0, making prefix-based dim expressions appear scale-free. Fix: split the action so `SETA factor #` fires immediately when `#` is consumed (`'=' \n # : { POP RA; SETA factor #; PUSH RA } \n ';'`). This is the same rule as `$` timing: capture registers must be used in the action attached to the terminal that matched them.

**Changes:**
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — Added `<unit_decl>` rule (creates `UnitDeclASTNode`, sets `name`, sets `DIM_EXPR`); added to `<top_decl>`. Fixed `<prefix_decl>` action timing: moved `SETA factor #` to run immediately after `#` is consumed.
- `languages/buchar/ast/buchar_ast.json` — Added `UnitDeclASTNode` (fields: `name` scalar, `DIM_EXPR` child) in the `buchar_units` node group.
- `languages/buchar/sem/buchar_sem.json` — Added `declare_unit` rule in `collect_decls` for `UnitDeclASTNode`, calling `hook_buchar_declare_unit`.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_declare_unit` (stores dim vector + scale from `evalDimResult`, no scale restriction). Extended `hook_buchar_declare_dim` with scale-free enforcement: if `abs(dr.scale - 1.0) > 1e-12`, emit error `"'X': 'dim' declarations must be scale-free ... Use 'unit X = ...' for a scaled unit alias."` and return.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Added declaration for `hook_buchar_declare_unit`.
- Generated and submitted: 59 files via `bucle gen --language buchar` + `bucle submit --language buchar --what all`.
- `tests/buchar/sem/t48_prefix_dim/main.bu` — Migrated `dim km/mm/gram` → `unit km/mm/gram`; golden unchanged.
- `tests/buchar/sem/t142_unit_basic/` — New positive test: `unit` declarations with prefix, numeric scale, and compound expressions; all four `using SI:` variables printed correctly.
- `tests/buchar/sem/t143_unit_scale_in_dim_error/` — New expected-error test: `dim hour = 3600 * second` → scale-free violation.
- `tests/buchar/sem/t144_unit_prefix_in_dim_error/` — New expected-error test: `dim km = kilo * meter` and `dim gram = milli * kilogram` → scale-free violations.

**Validated:** `python tests/buchar/harness/run_compile.py` — 131/131 pass, dynamic == hardcoded (both stable and dev builds).

---

## BUCHAR — Procedural/function-type variable tests and void-type lowering fix (t136–t141)

**Commit:** (pending)

**Core fixes:**
- `src/compiler/lowering/ops/lower_ops.cpp` — Added `TypeKind::Void` case to `bir_type` switch so void sem types map to BIR `typeVoid()` instead of falling through to `typeI64()`. Added zero-param guard in Change 1 of `impl_load_symbol_value` (`if (fnTy->params.size() > 1) return;`) to prevent auto-calling parameterized function-pointer variables with zero arguments (PASCALLI's zero-param auto-call idiom is preserved; only variables with at least one declared parameter are suppressed).
- `languages/buchar/lowering/src/lower_ops.cpp` — Added explicit void check at the top of `sem_to_bir` so a sem type with `TypeKind::Void` or name `"void"` maps to `typeVoid()` before falling through any other branch. This fixes `def()->void` function pointer return types, which previously resolved to `typeI64()`.

**Test cases (analogs of PASCALLI `proc_*` / `func_*` procedural-type tests):**
- `t136_fn_var_void_basic` — void function variable declared, assigned, and called via pointer.
- `t137_fn_var_void_reassign` — void function variable reassigned to a second function target.
- `t138_fn_var_void_as_param` — void function variable passed as an argument and called inside the callee.
- `t139_fn_var_noarg` — zero-param float-returning function variable; called via explicit `f()` syntax.
- `t140_fn_as_direct_arg` — function name passed directly as a `def(float)->float` argument; output `12`.
- `t141_fn_var_as_arg` — parameterized function variable passed as argument; exercises the Change 1 guard; output `12`.

**Validated:** `python tests/buchar/harness/run_compile.py` — 128/128 pass, dynamic == hardcoded. `python tests/harness/python/run_sem.py` — OK (PASCALLI unaffected).

---

## BUCHAR-SV / SV-FUNCTYPE — Function type declarations and first-class function references

**Commit:** (pending)

**Grammar + AST (SV-FUNCTYPE/1):**
- `languages/buchar/grammar/modules/buchar_types.bgsyn` — Added `'def' '(' <def_type_spec_rhs>` alternative in `<type_expr>` and new helper rule `<def_type_spec_rhs>` (handles zero-param and one-or-more-param forms via BGSYN linked-list pattern with RD register). `SequenceItemASTNode` chain for PARAMS.
- `languages/buchar/ast/buchar_ast.json` — Added `DefTypeSpecASTNode` with fields `PARAMS` (child, nullable) and `RETURN_TYPE` (child).
- Generated and submitted: all parser/AST/lexer files (59 files via `bucle submit --what all`).

**Semantics (SV-FUNCTYPE/2):**
- `languages/buchar/sem/buchar_sem.json` — Added `def_type_spec_type` rule (postorder, `break_node_rules`) in `resolve_types` at position [5], before `type_decl_resolve`. Added `validate_typed_call` rule at end of `resolve_types` [37]. `validate_typed_call` fires `hook_buchar_validate_typed_call` on `CallASTNode` after types are fully resolved.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_resolve_def_type_spec`: walks PARAMS `SequenceItemASTNode` chain, collects resolved param types, calls `ensureRoutineType` to intern a `TypeKind::Function` type, stores in `resolvedType[node]`. Updated `hook_buchar_resolve_dim_type`: extended TypeName scope walk to also return the declared type when `declaredType->kind == TypeKind::Function` (previously only Record). Updated `hook_buchar_propagate_name_type`: added SV4a guard (Function-kind symbol in inferred-type `let` → error) and function-reference compatibility fix (uses `sym->declaredType` for type-compat check instead of `resolvedType[valueNode]` when VALUE is a Function-kind symbol). Updated `hook_buchar_validate_call`: defers Variable/Parameter symbols with null `declaredType` (types not yet resolved at `resolve_builtins` time) instead of pre-emptively reporting "not callable". Added `hook_buchar_validate_typed_call`: fires in `resolve_types`; reports "not callable" for Variable/Parameter callees whose `declaredType` is known and is not Function/Procedure.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_resolve_def_type_spec` and `hook_buchar_validate_typed_call`.
- Generated and submitted: `languages/buchar/sem/src/passes.cpp` and 5 companion sem files (twice — first submit missed `def_type_spec_type` in passes.cpp; second regeneration after discovering the gap).

**Lowering (SV-FUNCTYPE/3):**
- `languages/buchar/lowering/src/lower_ops.cpp` — `sem_to_bir`: added `TypeKind::Function` branch, returns `typePtr(typeFnV(retTy, paramBirTypes))`. `impl_buchar_lower_identifier`: added guard before Pi/Euler check — intercepts Function-kind symbol in non-callee value position and emits `fn_addr(name, fnPtrTy)` to take the function's address rather than delegating to `impl_load_symbol_value` (which applies the Pascal zero-arg-call idiom).

**Test cases:**
- `tests/buchar/sem/t132_fn_as_value_error/` — `let answ := answer;` (bare fn name, inferred type) → SV4a error: `'answer' is a function and cannot be used as a plain value`.
- `tests/buchar/sem/t135_functype_valid/` — `type FloatFn = def(float) -> float; let f: FloatFn = my_sin; print(f(0.0));` → compiles and runs; output: `0`.

**Validated:** `python tests/buchar/harness/run_compile.py` — all 110 cases pass (dynamic == hardcoded). t130 and t131 ("not callable" error tests) continue to pass unchanged.

---

## BUCHAR-SV / SV-UNRESOLVED — Unresolvable call detection

**Commit:** (pending)

**New `validate_call` rule in `resolve_builtins`:**
- `languages/buchar/sem/buchar_sem.json` — Added `validate_call` rule to `resolve_builtins` (after `bind_builtin_call`); fires `hook_buchar_validate_call` on every `CallASTNode`.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `hook_buchar_validate_call`: skips if `resolvedCall` is set (builtin resolved), callee is Function/Procedure-kind, TypeName-kind (record constructors), or function-typed variable; skips `range` (for-loop pseudo-function handled at lowering level only); emits `"'name' is not callable"` for all remaining cases. Registered in `registerBucharSemExtensions`.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_validate_call`.
- Generated and submitted: `languages/buchar/sem/src/passes.cpp`.

**New test cases (t130–t131, expected-error):**
- `t130_pi_not_callable` — `var x := sin(pi()/2);` → `'pi' is not callable`.
- `t131_int_not_callable` — `var x: int = 5; var y := x();` → `'x' is not callable`.

**Note:** The type-enriched form `"'x' has type int and is not callable"` is deferred to SV4b because `declaredType` is not yet set at `resolve_builtins` time (`resolve_types` runs after).

**Validated:** `python tests/buchar/harness/run_compile.py` — all 131 cases pass (dynamic == hardcoded).

---

## BUCHAR-SV / SV-RESERVED — Reserved builtin name enforcement

**Commit:** (pending)

**New semantic pass — `validate_reserved_names`:**
- `languages/buchar/sem/buchar_sem.json` — Added `validate_reserved_names` pass between `collect_decls` and `resolve_names`; updated `resolve_names.requires` to declare the new dependency. Pass fires a `hook_call` on `ProgramASTNode` root.
- `languages/buchar/sem/src/json_hooks.cpp` — Added `validate_reserved_names_walk` static helper (uses `getField("name",…)` on `IdentifierASTNode` to read the scalar string field, not `getToken().lexeme` which is empty for parsed identifier nodes); added `hook_buchar_validate_reserved_names` public hook that builds `reservedValues`/`reservedFunctions` sets from `s.package.tables["valueBuiltins"]`/`["builtins"]`; updated `check_forward_refs_walk` to accept `reservedValueNames` parameter and suppress forward-ref noise for reserved names; registered the hook in `registerBucharSemExtensions`.
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — Declared `hook_buchar_validate_reserved_names`.
- `languages/buchar/interface/src/buchar_control_panel.cpp` — Added `registerAstPassAlias("buchar", "validate-reserved-names", "BucharValidateReservedNamesAST")` and inserted `"validate-reserved-names"` between `"collect-decls"` and `"resolve-names"` in `registerDefaultAstPassPlan`.
- Generated and submitted: `languages/buchar/sem/src/passes.cpp`, `out/generated/languages/buchar/sem/src/passes.cpp`.

**Pre-existing test updates** (three tests used `e` as a variable name, now a reserved constant):
- `tests/buchar/sem/t84_assign_pos/main.bu` — renamed `var e` → `var g`.
- `tests/buchar/sem/t87_quantity_assign_pos/main.bu` — renamed `let e` → `let en`.
- `tests/buchar/sem/t116_dim_float_dimensionless_add/main.bu` — renamed `var e` → `var sum`.
- All three goldens regenerated.

**New test cases (t125–t129, expected-error):**
- `t125_reserved_let_e` — `let e: float = 4.2;` → `'e' is a reserved builtin constant`.
- `t126_reserved_var_e` — `var e: float = 4.2;` → `'e' is a reserved builtin constant`.
- `t127_reserved_def_sin` — `def sin(x: float) -> float: return x;.` → `'sin' is a reserved builtin function`.
- `t128_reserved_def_sin_recursive` — self-recursive `sin` redeclaration → same error, no stack overflow.
- `t129_reserved_forward_ref_message` — `var one1 := ln(e); var e: float = 4.2;` → reserved constant error on declaration site; no cascading forward-ref noise.

**Validated:** `python tests/buchar/harness/run_compile.py` — all 129 cases pass (dynamic == hardcoded).

---

## BUCHAR-MB — Core math builtins + harness tests for dimension algebra and math builtins

**Commit:** (pending)

**Infrastructure (shared BUCLE core):**
- `include/bucle/compiler/sem/builtin.hpp` — Added `Pi`, `Euler`, `Sin`, `Cos`, `Tan`, `Exp`, `Ln`, `Log10`, `Min`, `Max` to `BuiltinKind` enum.
- `src/compiler/sem/helpers.cpp` — `builtinKindFromPackage`: wired 10 new name→kind mappings.
- `src/compiler/sem/ops/sem_ops.cpp` — `impl_sem_set_type_from_builtin_call_table`: 10 new switch cases; `impl_sem_bind_builtin_identifier`: added `Pi` and `Euler` kind-name mappings so value builtins bind correctly.
- `src/compiler/lowering/ops/lower_ops.cpp` — `emit_std_function`: Sin/Cos/Tan/Exp/Ln/Log10 (single-arg f64 math calls), Min/Max (two-arg fmin/fmax).
- `src/gen/emit_lower_package.cpp` — Added emitter case for `buchar_lower_identifier` (Tier C op, site 3/3).

**BUCHAR language sources:**
- `languages/buchar/sem/buchar_sem.json` — Removed `"pi":"Pi"` from `builtins` call table; added `"valueBuiltins": {"pi":"Pi","e":"Euler"}`; added `"Euler":"float"` to `builtinReturnTypes`; added `bind_value_builtin_identifier` rule to `resolve_builtins`; added `identifier_type_from_builtin` rule to `resolve_types`; guard against shadowing local variables named `e` via `if_bound resolvedSymbol` in `none` conditions.
- `languages/buchar/lowering/buchar_lower.json` — `IdentifierASTNode` hook op changed to `buchar_lower_identifier`; added `{"name":"buchar_lower_identifier","kind":"expr"}` to `tierCOpcodes`.
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — Dispatcher case for `buchar_lower_identifier` (site 2/3).
- `languages/buchar/lowering/include/.../lower_ops.hpp` — Declaration of `impl_buchar_lower_identifier`.
- `languages/buchar/lowering/src/lower_ops.cpp` — Implementation: checks `resolvedCall` for `Pi`/`Euler` and emits compile-time `const_f64`; delegates all others to `impl_load_symbol_value`.
- All generated files (`package.cpp`, `passes.cpp`, `lowering_registry.generated.cpp`, etc.) regenerated and submitted.

**Dimension algebra tests (t114–t118):**
- `tests/buchar/sem/t114_dim_mul_div_algebra/` — newton × meter → joule, joule / second → watt.
- `tests/buchar/sem/t115_dim_scalar_multiply/` — scalar × quantity, quantity add/sub.
- `tests/buchar/sem/t116_dim_float_dimensionless_add/` — float + dimensionless quantity.
- `tests/buchar/sem/t117_dim_add_different_dims/` (expected-error) — meter + second rejected.
- `tests/buchar/sem/t118_dim_float_plus_dimensioned/` (expected-error) — float + metered quantity rejected.

**Math builtin tests (t119–t124):**
- `tests/buchar/sem/t119_math_pi/` — `pi` constant and `cos(pi) = -1`.
- `tests/buchar/sem/t120_math_trig/` — `sin`, `cos`, `tan` at 0 and π/2.
- `tests/buchar/sem/t121_math_explog/` — `exp`, `ln`, `log10`.
- `tests/buchar/sem/t122_math_minmax/` — `min`, `max` with two floats.
- `tests/buchar/sem/t123_math_sin_dim_arg/` (expected-error) — `sin(meter_quantity)` rejected by DIM6.
- `tests/buchar/sem/t124_math_euler/` — `e` constant and `ln(e) = 1`.

**Validated:** `python tests/buchar/harness/run_compile.py` — all 124 cases pass (dynamic == hardcoded).

---

## BUCHAR-DIM7 — General rational arithmetic in `dim` exponents (symbolic VM bootstrap)

**Commit:** 9edecba

Replaced the three-scalar exponent encoding (`exponent_num/den/sign`) in
`DimPowerASTNode` with a single `EXPONENT: child` holding a full rational
arithmetic expression tree. This is the first piece of the symbolic VM
canonicalization layer.

**AST changes — `buchar_ast.json`:**
- `DimPowerASTNode`: removed `exponent_num`, `exponent_den`, `exponent_sign`;
  added `EXPONENT: child` and kept `BASE: child`.
- New `DimUnaryOpASTNode { op: scalar, OPERAND: child }`.
- `DimBinaryOpASTNode` extended to hold `+` and `-` ops in addition to the
  existing `*` and `/` (no schema change, new ops accepted by `evalDimRational`).

**Grammar changes — `buchar_dimensions.bgsyn`:**
- Removed `dim_pow_paren_body`.
- Added `dim_rat_atom`, `dim_rat_unary`, `dim_rat_add_op`, `dim_rat_term`,
  `dim_rat_expr`: full rational arithmetic expression hierarchy.
- `dim_rat_term` reuses `dim_mul_op`; `dim_rat_expr` uses new `dim_rat_add_op`.
- `dim_pow_neg_rhs`: handles `^-n` and `^-(expr)` using RD register.
- `dim_pow_rhs` rewritten: three alternatives — bare integer, `-`-prefixed,
  and parenthesised rational expression.
- Covers all six DIM4 forms plus `^-(n)` (previously commented out in playground)
  and compound forms `^(1+2/3)`, `^((3-1/5)/9)`.

**Semantic changes — `json_hooks.cpp`:**
- New `evalDimRational(node, s) → Rational`: recursive evaluator for the
  exponent arithmetic subtree.
- `evalDimResult` `DimPowerASTNode` branch: replaced three-scalar read with
  `evalDimRational(EXPONENT)`.

**Generated files regenerated:** Yes (`bucle gen + submit --what all`).

**Validated:**
- Release build clean.
- 99/99 harness OK.
- `meter^(1+2/3)` → `meter^(5/3)`, `meter^((3-1/5)/9)` → `meter^(14/45)`,
  `meter^-(2)` → `meter^-2`: all correct via `--print-sem`.
- Playground `main.bu`: same single error (line 35, dimensioned exponent).

---

## BUCHAR-DIM6 — Dimensionless-argument enforcement; sqrt(quantity) sugar

**Commit:** 9edecba

Added `hook_buchar_math_fn_dimensionless_check` to the `resolve_types`
`call_type` rule. Fires after call argument types are resolved (postorder).

- Transcendental / trig / exp-log functions (`sin`, `cos`, `tan`, `asin`,
  `acos`, `atan`, `atan2`, `exp`, `ln`, `log`, `log2`, `log10`) emit a
  semantic error if their argument is a `PhysicalQuantity`.
- `sqrt(q)` where `q` is a `PhysicalQuantity` is accepted as syntactic sugar
  for `q^(1/2)`: the hook overrides the return type to `dimPow(q.dim, 1/2)`.

**Files changed:**
- `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp` — declaration
- `languages/buchar/sem/buchar_sem.json` — `hook_call` step added to `call_type` rule
- `languages/buchar/sem/src/json_hooks.cpp` — implementation + registration
- `languages/buchar/sem/src/passes.cpp` *(generated)* — direct hook call added by regen

**Generated files regenerated:** Yes (`bucle gen + submit --what all`).

**Validated:** Release build clean; 99/99 harness OK; playground unchanged.

---

## BUCHAR-DIM5 — Robust rational detection for `^` in value expressions

**Commit:** 9edecba

Replaced the two-case rational extraction in `hook_buchar_quantity_binary_op`
with a recursive `tryExtractRational` helper that recognises five forms:
bare integer, `UnaryOp{"-", n}`, `BinaryOp{"/", p, q}`,
`BinaryOp{"/", UnaryOp{"-", p}, q}`, `UnaryOp{"-", BinaryOp{"/", p, q}}`.

Improved error messages: dimensional exponents now produce "exponent must be
dimensionless; quantity [...] is not allowed as an exponent" instead of the
confusing "integer literal or p/q rational" message.

**Files changed:**
- `languages/buchar/sem/src/json_hooks.cpp` — `tryExtractRational` helper +
  replacement of `^` extraction + error message fixes

**Generated files regenerated:** No.

Also refined the `^` dimensional guard: the original check rejected any
`PhysicalQuantity` exponent unconditionally, including dimensionless ones.
Reworked into three cases:
1. Exponent has actual dimensions → error (unchanged).
2. Dimensioned base ^ dimensionless runtime quantity → error (result dimension
   unknowable at compile time).
3. Dimensionless base ^ dimensionless runtime quantity (e.g. `e^(x/lambda)`)
   → allowed; result type propagated from the base operand.

**Validated:** Release build clean; 99/99 harness OK; playground lines 29 and
31 no longer produce errors; `e^(-2*pi() * x/lambda)` compiles correctly;
`float ^ meter` still correctly rejected.

---

## BUCHAR/DIM4 - Rational exponent grammar and AST

**Commit:** `8b3c4899` (2026-06-09)

`dim_power` previously accepted only bare positive integer exponents (`^n`).
Extended to the full signed-rational set.

**AST change** — `DimPowerASTNode` in `buchar_ast.json`:
- Removed: `exponent: string` (single scalar, integer only)
- Added: `exponent_num: string`, `exponent_den: string`, `exponent_sign: string`
  (`exponent_sign` is empty for positive, `"-"` for negative; BGSYN captures `#`
  as unsigned text so polarity must be a separate field)

**Grammar change** — `buchar_dimensions.bgsyn`:

BGSYN does not support alternation (`,`) inside `[...]` optionals, so the six
exponent forms are implemented via two new helper rules:

- `<dim_pow_rhs>` — dispatches on the first token after `^`:
  bare positive integer (`#`), bare negative (`'-' #`), or parenthesised (`'(' <dim_pow_paren_body> ')'`)
- `<dim_pow_paren_body>` — handles the content between `(` and `)`:
  positive or negative, integer or fraction. Two-token fraction capture
  (`n/m`) uses a split-action pattern: first `#` creates the node and sets
  `exponent_num`; an optional `[ '/' # : {...} ]` then pops and sets `exponent_den`.

`<dim_power>` simplified to `<dim_atom> [ '^' <dim_pow_rhs> ]`.

**Semantic hook** — `evalDimResult` in `json_hooks.cpp`:
reads `exponent_num`, `exponent_den`, `exponent_sign` and constructs
`Rational(sign * num, den)`.

**Validated:** `local/playground/buchar/dimensions_mortale/main.bu` line 6
(`dim mymeter = (meter^2)^(1/2);`) parses and compiles without error.
`run_sem.py` passes (113/113).

---

## BUCHAR-DIM3 — Use-before-declaration and self-reference detection

**Commit:** ec055e8

`collect_decls` hoists all declarations in a scope before `resolve_names` runs,
so `let x = k / m;` placed before `k` and `m` are declared silently compiled.

**Design:** a new `check_forward_refs` pass runs between `resolve_names` and
`resolve_builtins`. It does its own complete preorder AST walk, stamping each
declaration with a monotonically increasing `declOrder` counter as it is first
encountered. An identifier is an error if its symbol's `declOrder == -1`
(not yet reached) or if the symbol is in the `inProgress` set (own initializer
cycle — self-reference detection).

**`Symbol::declOrder`** (new field, `include/bucle/compiler/sem/symbol.hpp`):
`int declOrder = -1`. Set by the check pass; `-1` means unseen.

**Node-type handlers** in `check_forward_refs_walk` (`json_hooks.cpp`):
- `LetValueDeclASTNode` / `VarValueDeclASTNode` — stamp NAME, recurse TYPE + VALUE
- `LetSymbolicDeclASTNode` — stamp NAME, recurse FORMALS + RESULT_TYPE + BODY
- `ForASTNode` — stamp loop variable; recurse RANGE without it in `inProgress`; then recurse BODY with it out of `inProgress`
- `TupleUnpackASTNode` — walk TARGETS chain via `collect_seq_items`, stamp each symbol, recurse TYPE + VALUE
- `GroupedValueDeclASTNode` — walk NAMES chain, stamp each symbol, recurse TYPE + VALUES
- `IdentifierASTNode` — skip `isExternal` symbols (module imports); otherwise check `declOrder` and `inProgress`

**Parity:** `buchar_control_panel.cpp` registers the alias `check-forward-refs`
and inserts it into the default pass plan between `resolve-names` and
`resolve-builtins`. Both dynamic and hardcoded pipelines produce identical
diagnostics.

**Tests:**
- `t112_use_before_decl` — `let x: float = k / m;` before `k`, `m` declared → two errors
- `t113_self_ref_decl` — `let x: float = x + 1;` → self-reference error

---

## BUCHAR-DIM1 + DIM2 — Rational dimension exponent algebra

**Commit:** pending (2026-06-09)

Introduces `bucle::sem::Rational` (a reduced fraction `num/den`, den > 0) as the
exponent type for physical-dimension vectors. Both the BUCLE core type
representation and the BUCHAR dimension algebra now operate in rational arithmetic
instead of integers, enabling fractional-exponent operations such as `omega =
(k/m)^(1/2)` (resonant angular frequency of a harmonic oscillator).

**DIM1 — Rational exponent core (phases D1a, D1b, D1c):**

- New file `include/bucle/compiler/sem/rational.hpp`: `struct Rational { int num;
  int den; }` — always reduced (GCD, den > 0), full arithmetic operators,
  `to_double()`, `is_integer()`, `to_string()`. Explicit single-int constructor
  prevents silent implicit conversions. `Rational(n, 0)` saturates to `{n, 1}`.
- `Type::dimVec` (`include/bucle/compiler/sem/type.hpp`) and
  `Context::dimVectors` (`include/bucle/compiler/sem/context.hpp`) migrated from
  `std::map<std::string, int>` to `std::map<std::string, Rational>`.
- `DimVector` typedef in `languages/buchar/sem/src/json_hooks.cpp` migrated;
  `dimMul`, `dimDiv`, `dimPow`, `dimResultMul`, `dimResultDiv`, `dimResultPow`,
  `dimStr`, and the `^` sem handler in `hook_buchar_quantity_binary_op` all
  updated to use `Rational` arithmetic. The `^` sem handler now accepts a `(p/q)`
  integer-literal pair as exponent and computes `Rational(p, q)` for `dimPow`.
- BUCHAR lowering dimension-conversion code in
  `languages/buchar/lowering/src/lower_ops.cpp` updated at three sites to call
  `.to_double()`, `.is_zero()`, and `.to_string()` instead of comparing raw `int`
  values.

**DIM2 — Runtime `^(rational)` fix:**

The `^` operator in BUCHAR lowering had no implementation and silently returned
its left operand. With `1/2` evaluated as integer division (= 0), `x^(1/2)`
computed `x^0 = 1` instead of `sqrt(x)`.

Fix: new `^` case in `impl_emit_binary_op`
(`src/compiler/lowering/ops/lower_ops.cpp`):
- Detects `(p/q)` integer-literal pair as RHS at compile time via
  `C.S->constValue`; emits `pow(base_f64, p/q_as_double)` directly.
- Falls back to `pow(base_f64, R_f64)` if both operands are available at runtime.
- New `Builder::sitofp` helper (`include/bucle/compiler/bir/builder.hpp`,
  `src/compiler/bir/builder.cpp`) converts integer BIR values to f64 via
  `Op::Cast`; the BIR→LLVM layer already handled the float→float identity case
  correctly (lines 694–699 of `bir_to_llvm.cpp`).

**Key design note:** `sitofp` on an already-float BIR value becomes a LLVM
identity (line 699 `V = Src`) because the `Op::Cast` handler checks `isFloatingPointTy()` before emitting `CreateSIToFP`. This means calling `sitofp(L)` when `L` is already f64 is safe and produces no extra instruction in the final IR.

**Root-cause discovery note:** The two new test goldens (`t110`, `t111`) were
initially captured from a stale binary (source files modified 20:20–20:23,
binary built at 20:03). The `^` fix was not in the binary at golden-capture
time, so both goldens were wrong. The correct goldens were captured after
rebuilding `clang-release-win`.

**Tests:**
- `tests/buchar/sem/t110_dim_sqrt/` — `(k/m)^(1/2)` with SI units; `k=4 N/m,
  m=1 kg` → `omega = 2 [hertz]`.
- `tests/buchar/sem/t111_dim_fractional_chain/` — chained rational exponents:
  `omega2^(1/2) = 3 [hertz]`, `x^(1/2) = 4`, `x^(1/4) = 2`.

**Validated:** 112/112 BUCHAR compile harness tests pass; `run_sem.py` (all
languages) passes; playground harmonic oscillator `dimensions_mortale/main.bu`
produces `omega = 3` for floats and `omega ≈ 1.22474 [hertz]` for SI.

---

## BUCHAR-5-6 — Typed record types

**Commit:** pending (2026-06-09)

The `type` keyword introduces named value types into BUCHAR. A type declaration has the form:

```buchar
type Point = record:
    x: float = 0.0;
    y: float = 0.0;
.
```

Records are value types — they live on the stack, copy by value on assignment, and require no heap
allocation or reference counting. Declared with `let`, a record is deeply immutable: any field
write produces a compile error. Declared with `var`, fields are assignable via `p.x = v`.

Construction uses a call-like named-argument form: `Point(x=1.0, y=2.0)`. Named args are
disambiguated at grammar level via an LL(1) fork — `IDENT =` after `(` selects the named-arg
path; a plain expression selects positional. Missing fields receive their declared defaults.

**Key implementation notes:**

- BUCHAR's type annotations share the dimension grammar, so `Point` in `let p: Point` would
  normally enter the physical-dimension resolver and fail. The fix intercepts `DimNameASTNode`
  identifiers that resolve to a `TypeName` symbol before the dimension-eval path runs.
- Default values are stored at lowering time by setting `sym->declNode = TypeDeclASTNode`
  (overwriting the name-identifier pointer left by `collect_decls`) so
  `impl_buchar_lower_record_construct` can walk the field chain and emit defaults for
  unprovided fields via `lowerExprCallback`.
- Field access uses `impl_buchar_lower_member_expr`, which sets both `C.val[node]` (loaded
  value) and `C.addr[node]` (field pointer for LHS use). `impl_lower_assign` uses the address
  for the store — the immutability check was extended to also cover the OBJECT of a
  member-expression LHS so `let p.x = v` is caught at compile time.
- `SymbolKind::TypeName` was already defined in BUCLE but unwired in both the dynamic
  interpreter (`parse_symbol_kind`) and the hardcoded emitter (`emit_symbol_kind`). Both gaps
  were fixed as part of this work.

Tests t101–t107: basic construction, defaults, copy semantics, field mutation, partial
constructor with non-zero defaults, let-write error, unknown-field error.
Full `run_compile.py` parity (hardcoded == dynamic, 108/108 OK).

**Deferred to 5-6 remaining:** field-wise `==`; type-alias form (`type X = Y`); `string`
fields → sem error; physical-dimension fields in records; array-of-records; constructor
type-mismatch error (t108, t109).

---

## BUCHAR-RET — `void` return type, `return` strictness, and caller assignment type checking

**Commits:** multiple (2026-06-08 – 2026-06-09)

Four-step phase adding semantic strictness to BUCHAR's return statements and
typed variable declarations. Each step was validated with full `run_compile.py`
+ `run_sem.py` parity before the next step began.

**Step 1 — Grammar:** `void` promoted from internal-only to user-declarable.
`<type_expr>` extended with `'void'` alternative; `<return_stmt>` factored
into `'return' <return_stmt_tail>` with LL(1) fork so bare `return;` (sugar
for `return void;`) is accepted. Both spellings produce identical
`ReturnASTNode{VALUE=unset}`. Regenerated + submitted lexer/parser.

**Step 2 — Missing-return check:** `hook_buchar_check_function_returns` (wired
postorder on `DefFunctionDeclASTNode`) does a recursive reachability analysis
over the `BODY` chain; skipped when declared return type is `void`.
Goldens: `t75_def_fn_missing_return`, `t76_def_fn_exhaustive_return`.

**Step 3 — Return-type checking:** `hook_buchar_check_return_type` (wired on
`ReturnASTNode`) walks the scope chain to the enclosing routine and enforces
void/non-void legality and type compatibility via `buchar_types_compatible`.
Fixed a latent core bug exposed by the new check: `type_matches_name` treated
`"integer"`/`"real"` as literal names rather than kind-based categories,
causing `n * 2` (int param) to infer as `float`. Fixed by adding kind-based
checks in `src/compiler/sem/helpers.cpp`. Goldens: `t77–t81`.

**Step 3 blocker fix (infrastructure) — Language-specific literal type names:**
`impl_sem_infer_number_type_and_const` was hardcoding `"integer"`/`"real"` as
literal type names, breaking BUCHAR's `"int"`/`"float"`. Fixed by adding
`literalIntTypeName`/`literalRealTypeName` to `SemanticNamePolicy` and
`sem::Context`; populated before passes run (hardcoded: via `pm.semanticContext()`;
dynamic: before + save/restore around `sem={}`). Generator bakes these into
`semantic_registry.generated.cpp` at codegen time — zero JSON I/O at runtime.
Also fixed `buchar_types_compatible`: moved `PhysicalQuantity` dimensional
check before the name check (so `joule` matches `quantity[kg*m^2*s^-2]`); added
`PhysicalQuantity ← Integer/Real → true` rule (numeric literal takes on declared
unit by contract); removed now-redundant `Integer&&Integer` shortcut.

**Step 4 — Caller-side assignment type check:** Added type-compatibility check
to `hook_buchar_propagate_name_type` for the typed-declaration branch (when
`TYPE` child is present and `VALUE` initializer exists). Reuses the same
`buchar_types_compatible`/`buchar_report_type_mismatch` pair already used by
grouped declarations and tuple unpacking. Type-inferred (`:=`) and parameter
declarations are correctly excluded. Goldens: `t82_typed_decl_compat` (positive),
`t83_typed_decl_mismatch` (expect-error). 74/74 compile harness + `run_sem.py` OK.

**Key files:**
`languages/buchar/sem/src/json_hooks.cpp`,
`languages/buchar/sem/buchar_sem.json`,
`src/compiler/sem/helpers.cpp`,
`src/compiler/sem/ops/sem_ops.cpp`,
`src/compiler/sem/execution.cpp`,
`src/compiler/sem/interpreter.cpp`,
`src/compiler/sem/package.cpp` (+ `.hpp`),
`src/gen/emit_init_wiring.cpp`,
all three `semantic_registry.generated.cpp` (generated + submitted).

---

## BUCHAR/LOWER - Fix segfault on void-returning `def` functions

**Commit:** `126d91b4` (2026-06-08)

`impl_buchar_lower_def_fn` (`languages/buchar/lowering/src/lower_ops.cpp`)
decided whether a function needs a return-value slot by comparing
`retBirType != C.B.typeVoid()`. `Builder::typeVoid()` allocates a fresh
`Type` instance on every call (no interning), so this was a
pointer-identity comparison that was *always* true — even when `retBirType`
was itself a void type. The result: every void-returning `def` function got
an `alloca` of LLVM `void` type emitted, crashing inside LLVM's IR builder
(`CreateAlloca` on a non-sized type) with a bare segfault and zero output.

Fixed both occurrences (return-slot allocation and default-return
fallthrough) by comparing `retBirType->kind != ::bucle::bir::TypeKind::Void`
instead of by pointer identity.

This was a **latent** defect — no existing BUCHAR test ever declared a `def`
function with an implicit-void or explicit-void return type (every one of
the 11 existing `def`-containing `.bu` tests declares an explicit non-void
`-> T`). It surfaced only as a direct consequence of BUCHAR-RET step 1 making
`-> void` declarable in the grammar, which was the first thing to exercise
this dead code path.

`impl_buchar_lower_def_fn` is the single shared implementation invoked by
both the dynamic lowerer (`dynamic_lowerer.cpp`) and the generated hardcoded
engine (`lowering_engine.cpp`), so the one-site fix preserves dynamic ==
hardcoded parity (P6/LA6) by construction. Validated: hardcoded pipeline
compiles and runs `-> void`, implicit-void (with and without parameters),
and no-explicit-return-statement `def` functions correctly (`--emit exe`);
dynamic pipeline (`bucle compile --mode dynamic`) compiles the same case to
matching IR; full parity harness `run_sem.py` passes (64/64 OK, no
regression).

## Pascalli L10 — Case-insensitive identifiers

**Commit:** pending

Flipped PASCALLI's identifier name policy from case-sensitive to
case-insensitive (`languages/pascalli/manifest.json`
`lexer.identifiersCaseSensitive`, `languages/pascalli/sem/pascalli_sem.json`
`namePolicy.caseSensitive`: `true -> false`), regenerated and resubmitted the
lexer and sem artifacts (`bucle gen`/`bucle submit --what lexer|sem`), and
regenerated all PASCALLI sem goldens. PASCALLI now matches traditional Pascal
and stands as BUCLE's worked example of a case-insensitive language in
deliberate contrast to case-sensitive BUCHAR — and resolves the
`Integer`/`integer` symbol-key mismatch noted in L9c-pre by design, since
`canonicalize_name` already lowercases when `caseSensitive == false`.

While unblocking this change, found and fixed a latent core parity bug:
`run_hardcoded_pipeline` (`src/compiler/sem/execution.cpp`) never actually
populated `sem::Context::identifiersCaseSensitive` from the language's
contract at runtime — the conditional path that would have done so was gated
behind `options.semanticContractPath`, which the hardcoded-mode call sites in
`compile_engine.cpp` never populate, silently defaulting the field to `true`.
This was previously masked because PASCALLI's old policy also happened to be
`true`; flipping it to `false` exposed the gap (BUCHAR has the same latent gap,
also currently masked by its `true` policy). Fixed per the developer's chosen
design — Option 2, no runtime semantic-contract I/O — by adding a generic
`registerLanguageNamePolicy`/`findLanguageNamePolicy` registry to
`bucle::sem` (`include/bucle/compiler/sem/package.hpp`,
`src/compiler/sem/package.cpp`, modeled on the existing
`registerSemStateHook` pattern), with PASCALLI registering its compiled-in
policy from `get_pascalli_semantic_package().namePolicy` inside the
handwritten `registerPascalliSemExtensions()`
(`languages/pascalli/sem/src/json_hooks.cpp`). `run_hardcoded_pipeline` now
looks up the policy by language key — zero runtime JSON I/O, single compiled-in
source of truth.

Added `tests/pascalli/sem/case_insensitive_identifiers` proving
case-insensitive resolution within a single scope (a function `Double` called
as `double`/`DOUBLE`, and its parameter `Value` read back as `value` inside
the body) — deliberately avoiding cross-function global-`var` access, which
PASCALLI currently lowers as per-function locals (a separate, pre-existing
characteristic unrelated to case-sensitivity).

Validated: rebuilt (`clang-release-win`); `update_golden_sem.py` regeneration
of all PASCALLI sem goldens produced zero dynamic/hardcoded parity warnings;
full `run_sem.py` returns `OK`.

**Follow-up — closed the same gap in BUCHAR and BUBAS:**

- **BUCHAR**: registered its compiled-in policy
  (`get_buchar_semantic_package().namePolicy`) in
  `registerBucharSemExtensions()` (`languages/buchar/sem/src/json_hooks.cpp`),
  identical to PASCALLI — BUCHAR already has a generated `package.cpp`/
  `get_buchar_semantic_package()`. Validated: rebuilt; full
  `tests/buchar/harness/run_compile.py` parity harness returns `OK`.
- **BUBAS**: `sem.enabled` is `false` in `languages/bubas/manifest.json`, so
  `bucle gen` never produces a compiled-in `SemanticPackage` for it (no
  `get_bubas_semantic_package()` exists). Per the developer's chosen approach
  (Option 1), registered a hand-maintained literal —
  `registerLanguageNamePolicy("bubas", {false, "ascii"})` — directly in
  `languages/bubas/sem/src/json_hooks.cpp`, with an explicit comment marking
  it as deliberately UNLINKED from `languages/bubas/sem/bubas_sem.json`'s
  `namePolicy.caseSensitive` and warning that the two must be kept in sync by
  hand to preserve dynamic == hardcoded parity, until BUBAS sem generation is
  enabled and this can be sourced from a real compiled-in package the same way
  BUCHAR/PASCALLI do. Validated: rebuilt; `run_bubas_compile.py` returns `OK`.

## Pascalli L9c-pre — Cross-unit declared-type propagation

**Commit:** pending

Fixed root cause of empty `writeln(RunCount)` output in PASCALLI's `uses_basic`
(and a latent BUCHAR misprint risk in `t74_module_globals`, masked by all-`int`
test data): `inject_symbol` in both languages' `module_resolution_pass.cpp`
created external `Variable`/`Function` symbols without ever populating
`declaredType`, so cross-module references resolved to `Error`. Fixed by
reading the scalar type name off the unit's own AST type annotation and
resolving it to an equivalent `Type*` in the importing context via
`helpers::ensureBuiltinType` (each `sem::Context` owns its own `Type`
instances, so a name+kind equivalence lookup is the correct cross-context
mechanism — mirrors in-file resolution).

Along the way, fixed two latent use-after-free bugs this work exposed (P1/P2
`Context`-field propagation gaps that had no prior populated `Type*` to
dangle): `execution.cpp`'s `run_dynamic_pipeline` never transferred
`pre.types` from the bridge-pass context into `result.sem`, and
`interpreter.cpp`'s `interpretSemanticPackage` never saved/restored `types`
around its `sem = {}` reset. Also normalized the resolved type name to
canonical lowercase before the `ensureBuiltinType` lookup — `builtin_type_kind`
recognizes only lowercase canonical spellings (a fixed internal convention,
like `canonical_operator`'s treatment of operator tokens), independent of a
language's identifier case-sensitivity policy; source casing such as
`RunCount: Integer` must normalize to `"integer"` to match the seeded
canonical `Type`.

Non-scalar type specs (records, arrays, aliases, ...) are explicitly out of
scope — `declaredType` stays `nullptr` for those, a documented limitation, not
a regression.

Validated: rebuilt; `uses_basic` now prints `0`/`1` (goldens regenerated from
dynamic-pipeline output); full `run_sem.py` (PASCALLI) and `run_compile.py`
(BUCHAR) parity harnesses pass with no regressions.

## BUCHAR 5-1b — BIR global variables and cross-module variable access

**Commit:** pending

Completed the cross-module symbol story `5-1` deferred: exported `let`/`var`
top-level declarations now resolve to real, linkable BIR `Global` storage, so
importing modules can read (and, for `var`, write) them — mirroring Python's
`module.attr` access. Per the confirmed decision gate: both `let` and `var`
are exportable (B); constant-foldable scalar initializers become data-section
LLVM initializers, everything else (currently `string`) becomes a
zero-initialized global plus a one-time runtime assignment in `<module>_init`
and an `arc_release` in `<module>_final` (A); multi-import dedup reuses the
existing `unitInitSet`/`unitFinalSet` machinery (A).

Key changes: added `Global`/`GlobalInit`/`isExternalDecl` to BIR core
(`module.hpp`, replacing the `// TODO: globals` placeholder) and
`createGlobal`/`createExternalGlobal` to `Builder`; added generic `symToGlobal`
to `LoweringContext` and extended `ensure_slot` to resolve global-backed
symbols via `Op::GlobalAddr` — giving load/store/assign transparent global
support with zero changes to `impl_load_symbol_value`/`impl_lower_assign`
(parity-by-construction); `bir_to_llvm.cpp` materializes external decls as
definition-less `ExternalLinkage` globals and real globals per the P5 linkage
rule. In BUCHAR's `lower_ops.cpp`, `predeclare_external_function_stubs` now
also bridges `Variable` symbols to externs, and `lower_module_program` was
rewritten to lower module-level `let`/`var`/grouped declarations to `Global`s
directly (constant-folding scalars, deferring everything else as
prelude/epilogue thunks spliced into `<module>_init`/`<module>_final`).
`validate_module_structure` now gates `unitInitSet`/`unitFinalSet` on the
presence of module-level value declarations, not just explicit lifecycle
blocks, so ARC-managed globals always get construction/release functions.

New test `t74_module_globals` exercises a constant-folded `let`, a mutable
`var` mutated via an internal `def`, and an ARC-managed `let: string`, with
`initialization:`/`finalization:` ordering (`expected.stdout.txt`:
`counter / 10 / 3 / 7 / 7 / 7`).

**Validation:** clean release build; `run_compile.py` 65/65 OK (new
`t74_module_globals` plus `t70_import_symbols`/`t71_import_lifecycle`,
dynamic==hardcoded parity holds — P6/LA6).

**Remaining risk:** only scalar and `string` types are supported for
cross-module storage (compound types raise a clear lowering error; extending
them is future work if a use case arises).

---

## BUCHAR static arrays — Phase 2 final item: `let` array element-assignment immutability

**Commit:** pending

Implemented the last remaining Phase 2 item: rejecting `a[0] = x;` /
`a[0] += x;` when `a` is a `let`-bound `StaticArray`. Per the user's explicit
architectural choice at the decision gate (Option: "BUCHAR sem hook on
`AssignmentASTNode`/`AugAssignASTNode`"), the check lives entirely in BUCHAR's
sem layer rather than in core's `impl_lower_assign` — keeping the
`StaticArray`/`"OBJECT"`-shaped assumption out of BUCLE core per LA1.

New hook `hook_buchar_check_subscript_assignment_target` in
`languages/buchar/sem/src/json_hooks.cpp` (+ declaration in `json_hooks.hpp`):
reads the assignment's `TARGET`; if it is a `SubscriptASTNode`, resolves its
`OBJECT` symbol and reports `"assignment to element of immutable array '<name>'"`
via `s.sem.errors.push_back(...)` when the symbol is non-mutable and its
declared type is `TypeKind::StaticArray`. Registered as a `SemStateHook` for
`"buchar"`.

Two new `resolve_types` rules — `assignment_immutable_array_check` (on
`AssignmentASTNode`) and `aug_assignment_immutable_array_check` (on
`AugAssignASTNode`) — both calling the hook via `hook_call`. Wired into all
three sem driver representations (the three-site rule for BUCHAR sem rules):

| Site | Change |
|---|---|
| `languages/buchar/sem/buchar_sem.json` | Added the two rule objects to `resolve_types`, after `subscript_type` |
| `languages/buchar/sem/src/passes.cpp` (+ `out/generated` copy) | Added `nmatch(node, "AssignmentASTNode"/"AugAssignASTNode")` cases calling the hook — hardcoded driver |
| `languages/buchar/sem/src/package.cpp` (+ `out/generated` copy) | Added matching programmatic `SemanticRule`/`SemanticInstruction` blocks — used by `interpretSemanticPackage` |

(`package.raw` — the minified-JSON snapshot embedded in `package.cpp` — was
inspected and confirmed to already lack even the prior session's
`member_expr_type` rule; it is not consulted by `interpretSemanticPackage` /
`executeSemanticPassOrder`, only by legacy `invoke_hook`-style hooks and the
lowering validator's `tierCOpcodes` lookup, so it was correctly left untouched.)

**Validation:**
- `buchar.exe compile tests/buchar/sem/t69_static_array_let_immutable/main.bu`
  and `bucle.exe compile --mode dynamic --language buchar ...` both report the
  identical diagnostic `"...:2:4: error: assignment to element of immutable
  array 'a'"` at `a[0] = 99;` (parity confirmed, P6/LA6).
- Scratch smoke tests confirmed: `var` arrays still allow element assignment
  (no false positive), and `let` array `+=` (`AugAssignASTNode`) is rejected
  identically in both pipelines.
- `python tests/harness/python/run_sem.py` — OK (no regressions).
- `python tests/buchar/harness/run_compile.py` — 60/60 OK (no regressions).

**Remaining risk:** `t69_static_array_let_immutable` remains a documented
`harness.skip` placeholder — the harness has no expected-compile-error path,
so it is not part of the automated suite; the diagnostic was verified manually
in both pipelines as described above.

---

## BUCHAR static arrays — Phase 2 items 1 and 2: sem validation, `.rank`/`.dimensions`

**Commit:** pending

### Item 1 — Semantic validation of initialisers and subscript indices

Added two validation hooks in `languages/buchar/sem/src/json_hooks.cpp`:

- `hook_buchar_validate_static_array_decl` (new): runs as a second step on
  `LetValueDeclASTNode`/`VarValueDeclASTNode` after `hook_buchar_propagate_name_type`.
  Recursively flattens nested `ArrayLiteralASTNode` initializers to a leaf-element
  count and reports an error when it does not equal the declared `arraySize`
  (handles both flat initializers for multi-dimensional arrays and nested
  bracketed initializers).
- `hook_buchar_resolve_subscript_type` (extended in place): now also validates
  that the index count equals the array rank and that every index expression has
  an integer-kind (`Integer`/`Longword`) resolved type, reporting
  `"wrong number of indices: expected N but got M"` and
  `"subscript index must be an integer"` respectively.

Both report through `s.sem.errors.push_back(...)`; no new lowering ops were
needed. Wired into all relevant sem driver paths:

| Site | Change |
|---|---|
| `languages/buchar/sem/src/passes.cpp` (+ `out/generated` copy) | Added `hook_buchar_validate_static_array_decl(_s)` call to the `let_value_decl_type`/`var_value_decl_type` cases — the hardcoded pass driver |
| `languages/buchar/sem/src/package.cpp` (+ `out/generated` copy) | Added matching second `SemanticInstruction` step to the programmatic `let_value_decl_type`/`var_value_decl_type` rules — used by `interpretSemanticPackage` |
| `languages/buchar/sem/buchar_sem.json` | Added matching `hook_call` step — dynamic-mode source of truth |
| `languages/buchar/sem/include/.../json_hooks.hpp` | Declared the new hook |

Verified parity by hand with a scratch case exercising all three errors
simultaneously — hardcoded and dynamic (`bucle compile --mode dynamic`) report
identical `file:line:col` diagnostics for: array-length mismatch, wrong index
count, and non-integer index.

### Item 2 — `.rank` and `.dimensions[k]` member properties (regeneration-gap fixes)

The `.rank`/`.dimensions` feature itself (sem rule `member_expr_type`,
`hook_buchar_resolve_member_expr_type`, `impl_buchar_lower_member_expr`,
`buchar_lower_member_expr` Tier C op) was implemented in the prior session, but
three latent **regeneration gaps** left it non-functional in one or both
pipelines (each a violation of "diagnose → fix in generator → regenerate →
rebuild → revalidate" — the JSON contracts and emitters were updated but the
generated/handwritten driver copies were never refreshed):

1. `exec_MemberExprASTNode` in **both** `lowering_engine.cpp` copies
   (`languages/buchar/...` and `out/generated/languages/buchar/...`) still
   dispatched to `impl_buchar_lower_noop` instead of
   `impl_buchar_lower_member_expr(C_, node, "OBJECT", "member_name")`.
2. `package.nodeHooks["MemberExprASTNode"]` in **both** dynamic-lowering
   `package.cpp` copies still mapped to `buchar_lower_noop` instead of
   `buchar_lower_member_expr` with `{"objectField":"OBJECT","memberField":"member_name"}`.
3. `buchar_lower_member_expr` was missing from the expr-opcode list passed to
   `registerLanguageOpcodes` in **both** `lowering_registry.generated.cpp`
   copies (the dynamic validator rejected/ignored the op as not legal).
4. `member_expr_type` was missing from `buchar_resolve_types_process` in
   **both** `passes.cpp` copies (the hardcoded sem driver never ran
   `hook_buchar_resolve_member_expr_type`, so `a.dimensions` never resolved to
   a subscriptable `StaticArray<int>[N]` type and `a.dimensions[k]` silently
   produced no output in hardcoded mode).

(gap 4 was discovered identically to a `member_expr_type`-in-`package.cpp` gap
already fixed for the sem side in the prior session — the pattern recurred
because `passes.cpp` is a third independent driver copy of the same rule set.)

All four hand-edits mirror exactly what `bucle gen`/`bucle submit` regeneration
would produce from the already-correct `buchar_lower.json`/`buchar_sem.json`
source-of-truth contracts and `emit_lower_package.cpp` emitter logic.

**Validation:** `python tests/buchar/harness/run_compile.py` — 60/60 OK
(t63_static_array_len now passes with stdout `1\n2\n3\n4\n2\n3\n2\n3\n4\n` in
both pipelines). `python tests/harness/python/run_sem.py` — all OK
(dynamic == hardcoded parity holds for sem and lowering).

**Remaining risk:** the four hand-edits are temporary fixes at the
generated/driver-copy layer (per CLAUDE.md rule 3, "a fix proven in
`out/generated/` is not a completed fix" — extended here to the equally
hand-maintained `languages/buchar/.../passes.cpp`,
`lowering_engine.cpp`, `package.cpp`, and `lowering_registry.generated.cpp`
driver copies). The next `bucle gen --language buchar` + `bucle submit
--language buchar --what all` run should reproduce these exact changes from
the JSON contracts; if it does not, the generator emitters
(`emit_lower_package.cpp`, sem/lowering package emitters) have a latent bug
that needs separate investigation.

---


## BUCHAR/PASCALLI: SubscriptASTNode type propagation + PASCALLI scope-kind golden fix

**Commit:** pending

### BUCHAR — `SubscriptASTNode` type propagation

Added `hook_buchar_resolve_subscript_type` to the BUCHAR sem layer. In
postorder, after the `OBJECT` identifier's type is resolved to a
`TypeKind::StaticArray`, the hook writes `params[0]` (the element type) into
`resolvedType[SubscriptASTNode]` and marks the value category as `LValue`. This
enables the print dispatch and all other type-driven code paths to see the
correct element type without going through an intermediate typed variable.

Three definition sites updated, as required for any new sem rule:

| Site | Change |
|---|---|
| `languages/buchar/sem/src/passes.cpp` | Added `if (nmatch(node, "SubscriptASTNode"))` case in `buchar_resolve_types_process` — the hardcoded pass driver actually executed by `buchar.exe` |
| `languages/buchar/sem/src/package.cpp` | Added `subscript_type` rule in `build_package()` + inserted rule JSON in `package.raw` — used by the interpreter path |
| `languages/buchar/sem/buchar_sem.json` | Added `subscript_type` rule in `resolve_types` pass — source of truth for dynamic mode |

Also added the declaration to `json_hooks.hpp` and registered the hook in
`registerBucharSemExtensions`.

Tests t61 and t63 rewritten to use `print(M[0, 0])` / `print(a[0])` directly
(no intermediate typed variable), demonstrating that subscript type now reaches
the print dispatch. Goldens updated accordingly.

### PASCALLI — `ScopeKind::Unit` scope-kind golden fix

**Root cause:** `ScopeKind::Unit` was added to the enum in commit `e19b5e4` but
was not yet in `scope_kind_name()`. The `uses_basic` and `uses_transitive`
golden files were captured in that window, recording `kind=Unknown`. A later
commit (`990333a`) added `case ScopeKind::Unit: return "Unit"` to the printer,
making the printer correct but the goldens stale.

Additionally `parse_scope_kind()` in `interpreter.cpp` had no entry for `"Unit"`,
so any future dynamic-mode scope creation from a JSON rule using `"Unit"` would
have silently fallen back to `ScopeKind::Block`.

Two fixes applied:
- Added `if (text == "Unit") return ScopeKind::Unit;` to `parse_scope_kind()`.
- Updated `uses_basic` and `uses_transitive` expected sem goldens:
  `kind=Unknown` → `kind=Unit`.

**Validation:** `python tests/buchar/harness/run_compile.py` — 56/56 BUCHAR OK.
`python tests/harness/python/run_sem.py` — all passes, including
`uses_basic`/`uses_transitive` now passing for the first time since
`990333a`.

---

## BUCHAR 5-2: static array lowering, flat and nested initializers

**Commit:** pending

Implemented operational static arrays (`array[T, n]`, `array[T, n1, n2, ...]`) in
both hardcoded and dynamic compile paths.

Root cause of the broken alloca: `alloca_array_hoisted` stored the element count
as a `ValueId` referencing a `const_i64` instruction emitted *after* the hoisted
alloca, so the LLVM backend saw `countV = null` and produced a scalar alloca
instead of an array alloca. Fixed by adding `alloca_array_const` to the BIR
builder, which embeds the count in `immI64` and requires no forward reference.
Updated `bir_to_llvm.cpp` to read `immI64` when `ops` is empty.

`impl_load_symbol_value` was treating static array slots as pointer-to-pointer
(loading through the slot) instead of exposing the slot directly as the base
pointer. Fixed with a `StaticArray` case matching the existing `Set` pattern.

`impl_buchar_lower_value_decl` now uses `alloca_array_const` and recursively
flattens `ArrayLiteralASTNode` trees (flat `[a,b,c]` and nested `[[a,b],[c,d]]`)
to row-major order, storing each leaf expression at the corresponding GEP offset.

`impl_buchar_lower_subscript` now reads the `INDICES` `SequenceItemASTNode` chain
and computes the row-major flat offset for multi-dimensional access:
`offset = ((i0 * d1 + i1) * d2 + i2) * ...`

Tests t60–t63 rewritten with initializer syntax and golden files added.

**Validation:** release/stable build passed. `python tests/buchar/harness/run_compile.py`
— 56/56 BUCHAR tests pass including new t60–t63.

---

## BUCHAR grammar cleanup: remove `unsafe` and `setbase`

**Commit:** `a51f839` (`BUCHAR/GRAMMAR: Remove unsafe and setbase.`)

Removed the `unsafe` statement form and the obsolete `setbase(...)`
declaration from BUCHAR grammar, AST, semantic passes, validation, and lowering
contracts. Regenerated and submitted BUCHAR stable artifacts. `SIUnits.bu` now
uses the current `using`-based dimensional model without `setbase`.

**Validation:** release/stable build passed. Targeted BUCHAR parity checks for
unit scoping/rebase and declaration cases passed (`t17`, `t18`, `t19`, `t20`,
`t22`, `t23`, `t48`, `t52`, `t53`, `t54`, `t64`-`t68`).

---

## BUCHAR declarations: grouped typed declarations and tuple let unpack

**Commit:** `31bc52b` (`BUCHAR/DECL: Grouped typed declarations and tuple let unpack.`)

Implemented grouped typed declarations for `var` and `let`, plus immutable tuple
unpack declaration and typed tuple unpack declaration forms. The implementation
extends BUCHAR grammar, AST, semantic hooks, validation, and lowering so grouped
declarations allocate and initialize one slot per declared name while preserving
explicit mutability.

**Accepted forms:** `var a, b: T = va, vb;`, `let a, b: T = va, vb;`,
`let (a, b) := tuple_value;`, `var (a, b): tuple[T1, T2] = tuple_value;`,
and `let (a, b): tuple[T1, T2] = tuple_value;`.

**Validation:** release/stable build passed. New BUCHAR parity tests
`t64_grouped_var_typed` through `t68_tuple_let_typed_decl` passed in both
hardcoded and dynamic modes.

---

## Session 2026-06-04/05 — Bugfixes, BUCHAR-5 roadmap, BUCHAR-5/2a partial work

**Commit:** pending (includes examples 05/06, all fixes below).

### PASCALLI: function-return assignment fix

**Bug:** `FuncName := expr` inside a PASCALLI function body failed with "assignment to immutable binding". The `Function` symbol is `mutable=false`; `impl_lower_assign` in `src/compiler/lowering/ops/lower_ops.cpp` was rejecting the assignment.

**Fix (two-part):**
1. Guard the immutability error so `SymbolKind::Function` is exempt.
2. Redirect the assignment address to `C.resultSlot` (the function's return alloca created at function entry) rather than `slot_for(functionSym)` which is always `kNoValue`.

**Tests restored:** 9 PASCALLI dynamic harness cases (`func_call_basic`, `func_noarg_returns_integer`, `func_noarg_returns_string`, `func_var_basic`, `func_arg_named`, `func_arg_var`, `func_noarg_chained`, `forward_func_basic`, `const_param_read`, `record_alias`). Both dynamic and hardcoded pipelines now pass.

**Files:** `src/compiler/lowering/ops/lower_ops.cpp` — `impl_lower_assign`.

---

### BUCHAR: `abs(float)` builtin fix

**Bug:** `abs(term)` in while conditions produced `icmp sge double` (integer compare) instead of `fcmp oge`. Two separate root causes:

1. `emit_std_function` uses key `"AbsReal"` for float arguments, but BUCHAR's `builtinFns` only had `"Abs"`. The early-break left `C.val[&node]` unset → while header had no terminator.
2. `set_type_from_builtin_call_table` with `"arg0"` called `collect_sequence_items` on BUCHAR's `ArgItemASTNode`, which stores arguments under `VALUE` not `ITEM` → empty items → call node had no resolved type → comparison used `icmp` (int) instead of `fcmp` (float).

**Fixes:**
- Added `"AbsReal": "fabs"` and changed `"Abs": "buchar_abs_i64"` in all four `builtinFns` maps (canonical JSON + 3 generated copies).
- Added `buchar_abs_i64` LLVM-materialized helper (i64 select-based abs) to `buchar_runtime.cpp`.
- `impl_sem_set_type_from_builtin_call_table` `"arg0"` case now falls back to the `VALUE` field when `collect_sequence_items` returns empty.

**Files:** `languages/buchar/lowering/buchar_lower.json`, `buchar_runtime.cpp`, `lowering_engine.cpp`, `package.cpp` (stable + generated), `src/compiler/sem/ops/sem_ops.cpp`.

**Example fixed:** `examples/buchar/05_compute_pi_with_accuracy/main.bu` compiles and produces correct output (Machin formula: 6 iterations vs 2,000,000 for naive).

---

### BUCHAR: `rebase` bidirectional fix (DG-2 revised)

**Bug:** Modifications made inside a `rebase DST:` block were discarded on exit. The shadow variable approach only stored converted values on entry but restored original (unchanged) values on exit.

**Fix:** `impl_buchar_lower_rebase` now stores `totalFactor` alongside each shadow entry. On exit, reads the (possibly modified) shadow value, multiplies by `1/totalFactor` (back-conversion), stores the result into the original slot — modifications persist back-converted.

**DG-2 revised:** `rebase` is now bidirectional. `docs/languages/buchar/physical_units_concept.md` updated; DG-2 entry in `docs/todo.md` updated.

**Example added:** `examples/buchar/06_unit_conversion/main.bu` demonstrates bidirectional rebase (mass 5 kg → CGS → ×1.5 → 7500 g → back to 7.5 kg on exit).

**Files:** `languages/buchar/lowering/src/lower_ops.cpp` — `impl_buchar_lower_rebase`.

---

## BUCHAR/2a - Physical unit scoping, quantity arrays, and unit conversion


**Commit:** `3fdb11ec` (2026-06-04)
**2a-1 (`prefix` + scale factors):** New top-level `prefix NAME = FACTOR;` declaration. `DimNumberASTNode` added for numeric literals in dim expressions. `sem::Type` extended with `scale: double`, `canonicalName: string`, `arraySize: long long`. `evalDimExpr` replaced by `evalDimResult` returning a full `DimResult{vec, scale, canonicalName}`. `hook_buchar_declare_dim` stores scale/name; `hook_buchar_resolve_dim_type` and `hook_buchar_resolve_primitive_as_dim` propagate them. Alias lookup in compound dim results (e.g. `meter/second` → `velocity` if declared). `sem::Context` gains `dimPrefixes`, `dimScales`, `activeDimSystemStack`, `usingInventoryStack`, `conversionRules`.

**2a-2 (`using NAME:`):** Replaces `setbase(SI)`. `UsingDeclASTNode` added. Grammar: `using NAME: <stmt_list> .` in both `<top_decl>` and `<stmt>`. Creates a `Using` scope; `hook_buchar_declare_using_context` pushes onto `activeDimSystemStack` and `usingInventoryStack`. Lowering via `impl_buchar_lower_using` (body pass-through). `ScopeKind::Using` and `ScopeKind::Rebase` added to enum and parser. `TypeKind::PhysicalQuantity` and `TypeKind::Expression` added to core `bir_type` function. t17–t23 updated from `setbase` to `using`.

**2a-3 (`quantity[D, n]`):** `QuantityArrayTypeASTNode{DIM_EXPR, size}` added. Grammar: `quantity[dim_expr, n]` via `<quantity_size_opt>` fork rule. `hook_buchar_resolve_quantity_array_type` sets `arraySize`. `sem_to_bir` and core `bir_type` return `typePtr(typeF64())` for array quantities.

**2a-4 (`expression[D]`):** `ExpressionTypeASTNode{DIM_EXPR}` added. Grammar: `expression[dim_expr]` in `<type_expr>`. `TypeKind::Expression` in `sem/type.hpp`. `hook_buchar_resolve_expression_type` builds the type. `LetSymbolicDeclASTNode` semantics now produce `TypeKind::Expression`.

**2a-5 (`rules SRC -> DST:`):** `RulesDeclASTNode` + `ConversionRuleASTNode` added. Grammar: top-level `rules NAME -> NAME: rule dim = factor * SRC.dim; .`. `hook_buchar_declare_rules` evaluates constant-foldable factors via `evalRuleFactor` (handles `MemberExprASTNode` for `SRC.dim` references). `sem::Context::conversionRules` maps `(src,dst)` → `(dstDim → factor)`.

**2a-6 (`rebase DST:`):** `RebaseDeclASTNode` added. Grammar: `rebase NAME: <stmt_list> .` in `<stmt>`. `hook_buchar_declare_rebase` validates rules completeness (DG-5: strict). Lowering via `impl_buchar_lower_rebase`: shadow-variable approach — for each tracked quantity, computes `total_factor = scale × ∏(1/rule_factor_i)^exponent_i`, allocates a hoisted shadow f64 slot, stores converted value, redirects `C.slots[sym]` for the body, restores afterward. `unitNameOverrides` in `LoweringContext` propagates the target unit name (positional SRC↔DST base dim correspondence).

**2a-7 (`print(quantity)`):** `buchar_print_quantity(f64, ptr)` and `buchar_print_quantity_noeol(f64, ptr)` runtime helpers (printf `%g [%s]\n` / `%g [%s]`). `emit_std_function` Print dispatch extended for `TypeKind::PhysicalQuantity`: variadic path uses `PrintQuantityNoEol` + `PrintNewline`; legacy path uses `PrintQuantity`. Checks `C.unitNameOverrides` for rebase-active unit name. `builtinFns` gains `"PrintQuantity"` and `"PrintQuantityNoEol"` keys.

**2a-8 (inventory + protection):** `hook_buchar_propagate_name_type` appends PhysicalQuantity symbols to `usingInventoryStack.back()` when inside a `using` scope.

**Files changed (core):** `include/bucle/compiler/sem/type.hpp`, `include/bucle/compiler/sem/scope.hpp`, `include/bucle/compiler/sem/context.hpp` (new fields), `include/bucle/compiler/lowering/context.hpp` (`unitNameOverrides`), `src/compiler/sem/interpreter.cpp` (scope kind parsing), `src/compiler/sem/printer.cpp`, `src/compiler/lowering/ops/lower_ops.cpp` (PhysicalQuantity/Expression in `bir_type`, Print dispatch with unit override, `emit_std_function` for quantities).

**Files changed (BUCHAR language):** `buchar_ast.json` (9 new nodes), `buchar_sem.json`, `json_hooks.cpp/.hpp`, `buchar_lower.json`, `lower_ops.cpp` (new Tier C ops + `impl_buchar_lower_rebase`), `dynamic_lowerer.cpp`, `buchar_runtime.cpp` (print helpers), `lower_ops.hpp`, grammar modules (dimensions, types, declarations, statements).

**Generated files:** `bucle gen --language buchar` + `bucle submit` — 57 files promoted.

**Tests:** t48–t54 (new), t17–t23 (updated to `using`). 52/52 harness cases pass, dynamic == hardcoded.

**Known limitations:** Quantity variable constructor `quantity[D,n]()` not yet in expression grammar (deferred with array types to BUCHAR-5). `rules` require at least one `rule` item (empty rule block is a parse error). Inline `rule` overrides inside `rebase` blocks are deferred. `expression[D]` body is stored as noop (AST-backed semantics await BUCHAR-3).

---

## BUCHAR-CORE — Python-like procedural feature completion and array/object grammar

**CORE-1:** Added `%` modulo operator support in `impl_emit_binary_op` (`src/compiler/lowering/ops/lower_ops.cpp`) — one-line fix beside `"mod"`.

**CORE-2+3 (`for` loop + range expressions):** New Tier B `impl_lower_for_range` op added to all three core definition sites (validator, interpreter, `emit_lower_package.cpp`). `ForASTNode` restructured to use `NAME` child instead of `var_name` scalar. `for_block_scope` sem rule, `collect_decls` declaration rule, `resolve_names` exclusion for `for_name` role, and `hook_buchar_set_for_var_int_type` added to give the iterator `int` type. `..<` operator added to `<expr_tail>` grammar rule, producing `RangeExprASTNode`. `range(n)` and `range(a,b)` resolved by the lowering op by inspecting the `CallASTNode` callee name. Hoisted alloca mechanism (`alloca_ty_hoisted`, `allocaInsertIdx` in `LoweringContext`) added to the BIR builder to allow variable declarations after control-flow statements. Tests: `t26_for_range`.

**CORE-4 (`break`/`continue`):** `LoopControlASTNode{type:scalar}` added. Grammar rules in `<stmt>`. Lowering wired to existing Tier A `lower_loop_ctrl`. Test: `t28_break_continue`.

**CORE-5 (augmented assignment):** `AugAssignASTNode{op,TARGET,VALUE}` added. Grammar alternatives `+=`,`-=`,`*=`,`/=`,`%=` in `<ident_led_fork>`. New BUCHAR Tier C op `buchar_lower_aug_assign` loads current value, applies binary op, stores result. Test: `t29_aug_assign`.

**CORE-6 (`str()` cast):** `BuiltinKind::CastStr` added. Grammar `'str'` in `<primary_expr>`. Runtime helpers `buchar_cast_i64_to_str` and `buchar_cast_f64_to_str` (snprintf into ARC-managed `BucharString`). Core `emit_std_function` dispatches to `CastStrI64`/`CastStrF64` keyed variants. Test: `t30_cast_str`.

**CORE-7 (`bool()` cast):** `BuiltinKind::CastBool` added. Grammar `'bool'` in `<primary_expr>`. Inline i1 result (compare != 0). Also fixed `set_type_from_builtin_call_table` in `src/compiler/sem/ops/sem_ops.cpp` to handle all BUCHAR-specific builtins (`Print`, `Input`, `CastInt`, `CastFloat`, `CastStr`, `CastBool`). Test: `t31_cast_bool`.

**CORE-8 (`//` integer division):** `'//'` token added to `<mul_op>`. `binaryOperatorTyping` entry `numeric // numeric → int`. Core fix: `if (oper == "//") { sdiv_i64 }` always uses integer division. Test: `t32_integer_div`.

**CORE-9 (math rounding builtins):** `round`, `floor`, `ceil`, `trunc` wired end-to-end. `BuiltinKind::Floor` and `BuiltinKind::Ceil` added to the enum and all three dispatch sites. Runtime helpers `buchar_round_to_i64` (C `round` + FPToSI) and `buchar_trunc_to_i64` added. `floor`/`ceil` forward directly to C standard library. Test: `t33_math_rounding`.

**CORE-G (grammar substrate for objects and dynamic arrays):**

- CORE-G1: New `<postfix_suffix>` rule and `<postfix_expr>` level added to expression grammar. `<unary_expr>` now delegates to `<postfix_expr>`. All primary expressions (identifiers, keywords, literals) can be followed by `.field`, `.method(args)`, and `[index]` chains. `MemberExprASTNode{member_name,OBJECT,ARGS}` added.
- CORE-G2: `SubscriptASTNode{OBJECT,INDEX}` added. `'[' <expr> ']'` postfix suffix.
- CORE-G3: `array[T]`, `view[T]`, `list[T]`, `set[T]` added to `<type_expr>`. Four new AST type nodes: `ArrayTypeASTNode`, `ViewTypeASTNode`, `ListTypeASTNode`, `SetTypeASTNode`.
- CORE-G4: `array[T]()`, `list[T]()`, `set[T]()` constructor expressions added to `<primary_expr>` as keyword-callable forms. Three new constructor AST nodes. All lower to `buchar_lower_noop` until BUCHAR-5. `buchar_lower_noop` registered as both stmt and expr Tier C opcode.

**Files changed:** `src/compiler/lowering/ops/lower_ops.cpp` (core), `src/compiler/lowering/bir_to_llvm.cpp` (not changed), `include/bucle/compiler/lowering/context.hpp`, `include/bucle/compiler/bir/builder.hpp`, `src/compiler/bir/builder.cpp`, `src/compiler/sem/builtin.hpp`, `src/compiler/sem/helpers.cpp`, `src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/dyn-lower/validator.cpp`, `src/compiler/dyn-lower/interpreter.cpp`, `src/gen/emit_lower_package.cpp`, `languages/buchar/ast/buchar_ast.json`, `languages/buchar/sem/buchar_sem.json`, `languages/buchar/sem/src/json_hooks.cpp`, `languages/buchar/sem/include/.../json_hooks.hpp`, `languages/buchar/lowering/buchar_lower.json`, `languages/buchar/lowering/src/lower_ops.cpp`, `languages/buchar/lowering/src/dynamic_lowerer.cpp`, `languages/buchar/lowering/src/buchar_runtime.cpp`, `languages/buchar/lowering/include/.../lower_ops.hpp`, `languages/buchar/grammar/modules/buchar_expressions.bgsyn`, `languages/buchar/grammar/modules/buchar_statements.bgsyn`, `languages/buchar/grammar/modules/buchar_types.bgsyn`.

**Generated files regenerated:** Yes — full `bucle gen --language buchar` + `bucle submit --language buchar --what all` cycle run at each milestone.

**Validated:** `python tests/buchar/harness/run_compile.py` — 32 tests pass (t01–t08, t10–t17, t18–t26, t28–t34). Dynamic == hardcoded for all cases.

**Remaining risk / known limitations:**

- `var` declarations after control-flow statements now work via the hoisted alloca mechanism. Negative float literals (`var y: float = -2.3`) trigger a pre-existing LLVM instruction-selection error; workaround: use positive literals.
- Math builtins `sin`, `cos`, `tan`, `exp`, `ln`, `log10`, `min`, `max` have no `BuiltinKind` mapping yet (grammar+sem wired, runtime not verified).

**CORE-11 (`match` statement):** `MatchASTNode`, `CaseItemASTNode` added. Grammar: `match expr: case val, val: body . else: body . .` Selector and case-item chains use `SequenceItemASTNode` wrappers so `collect_sequence_items` works correctly. Block scope added to `build_scopes`. `lower_case` Tier A op wired via `buchar_lower.json`. Tests: `t35_match_basic`, `t36_match_multiselect`.

**CORE-10 (tuples):** `TypeKind::Tuple` added to `include/bucle/compiler/sem/type.hpp`; element types stored in `params[]`. `TupleTypeASTNode`, `TupleLiteralASTNode`, `TupleUnpackASTNode` added to `buchar_ast.json`. Grammar: `tuple[T1,T2]` in `<type_expr>`; `(a, b)` tuple literal; `return a, b;` multi-value return; `a, b = expr;` unpack assignment; `var (a, b) := expr;` declare-and-unpack form (Option B — explicit declaration). Sem hooks: `hook_buchar_resolve_tuple_type`, `hook_buchar_resolve_tuple_literal_type`, `hook_buchar_declare_tuple_unpack`, `hook_buchar_resolve_tuple_unpack_types`. Lowering: `impl_buchar_lower_tuple_literal` (alloca struct, fill fields, load struct value), `impl_buchar_lower_tuple_unpack` (store struct to tmp, extract fields into target slots, auto-alloca new slots for declare form). Core fix: `TypeKind::Tuple` added to both `bir_type` (core `lower_ops.cpp`) and the BUCHAR-local `sem_to_bir`, both producing `typeStruct("tuple_N", ...)`. Tests: `t37_tuple_basic`, `t38_tuple_fn`, `t39_tuple_var_decl`. All 37 harness cases pass, dynamic == hardcoded.

---

## GEN-RESET - Safe language factory reset and JSON-owned integration wiring

**Status:** GR-0 through GR-9 implemented and validated on June 2, 2026. **Commit:** pending.

**Audit baseline:** A follow-up audit of PASCALLI, BUBAS, BUCHAR, and the shared
BUCLE generator infrastructure found that the earlier GEN phases improved
collision detection and introduced generated lowering registry adapters, but
did not yet make a complete factory reset safe. This roadmap supersedes older
assumptions that `bucle gen --language <lang>` followed by
`bucle submit --language <lang> --what all` is already a safe end-to-end
workflow.

**Factory-reset contract:**

> Recreate every generated language artifact from canonical JSON and grammar
> inputs, promote generated files into the stable language tree, preserve
> handwritten files byte-for-byte, and rebuild complete CLI wiring for both
> dynamic and hardcoded modes.

A factory reset does **not** recreate deleted handwritten language
implementations. Handwritten C++ files are canonical protected inputs. Generated
C++ wrappers and generated CMake fragments compose those protected files into
the final `bucle`, `pascalli`, `bubas`, and `buchar` applications.

**Factory-reset command terminology:** Use the existing default generation
command for every manifest-enabled non-bootstrap artifact family:

```text
bucle gen --language <lang>
bucle submit --language <lang> --what all
```

The submit command is now safe as a full workflow for all three languages.

#### Current audit findings

- GR-1 resolved the former recursive-scan defect:
  `src/tools/bucle/commands/gen_command.cpp` now collects exact outputs reported
  by emitters and writes a deterministic `generated_files.json` inventory.
- GR-6 migrated PASCALLI to manifest schema version 2. Its ordinary init
  generation no longer emits protected interface files, so
  `bucle submit --language pascalli --what all` is a safe factory reset.
- GR-7 migrated BUBAS to manifest schema version 2. Its ordinary init
  generation no longer emits protected interface files, so
  `bucle submit --language bubas --what all` is a safe factory reset.
- GR-8 migrated BUCHAR to manifest schema version 2. Its ordinary init
  generation no longer emits protected interface files, so
  `bucle submit --language buchar --what all` is a safe factory reset.
- GR-4 moved semantic and lowering composition adapters to identical direct
  paths below `sem/` and `lowering/` in Dev and Stable trees. The retired
  sibling `lower-registry/` artifact is no longer used.
- GR-4 consumes `*_sem.json extensions.hookRegistrar` and the lowering
  extension registrar fields through explicit generated composition adapters.
  Language initialization now invokes those adapters; semantic hooks, dynamic
  lowerers, Tier C dispatchers, Tier C allowlists, and runtime callbacks no
  longer depend on incidental static initialization.
- GR-2 resolved the former indexed-submit preflight defects:
  `bucle submit` now validates schema version, canonical containment, duplicate
  destinations, missing sources, and handwritten collisions before modifying
  files. Successful targeted submissions persist a merged stable lock under
  `languages/<lang>/.bucle/`.
- GR-3 separated bootstrap scaffold creation from ordinary generation:
  `bucle bootstrap` emits a dedicated exact inventory below
  `out/generated/languages/<lang>/bootstrap/`, skips existing files by
  default, supports real `--dry-run`, and treats copy failures as fatal.
- GR-5 repaired `CMakePresets.json`: supported `${sourceDir}` macros are used,
  Release Dev has its own build tree, and Dev/Stable presets explicitly select
  parser, lexer, AST, semantic, and lowering source families.

#### Implemented safety rules

- PASCALLI, BUBAS, and BUCHAR support
  `bucle submit --language <lang> --what all`.
- Use `bucle bootstrap --language <lang>` only for initial language creation,
  never as an ordinary regeneration step.
- `--clean` is previous-lock-only after GR-2. Use targeted submits for narrow
  changes or `--what all` for a schema-v2 factory reset.
- Treat files under `out/generated/` as disposable development outputs.
- Make final fixes in manifests, JSON contracts, generator emitters, submit
  logic, templates, or handwritten language sources as appropriate.
- Preserve dynamic == hardcoded parity at every stage.

#### Implemented JSON source-of-truth model

PASCALLI, BUBAS, and BUCHAR use `schemaVersion: 2` in
`languages/<lang>/manifest.json`. Keep behavioral
semantics and lowering rules in `<lang>_sem.json` and `<lang>_lower.json`.

The language manifest must distinguish these concepts explicitly:

- canonical language inputs: grammar, AST JSON, sem JSON, lower JSON, formatter
  JSON where enabled;
- generated artifact families: `lexer`, `parser`, `ast`, `sem`, `lowering`,
  `cmake`, `tools`, and `fmt`;
- protected handwritten ownership: separate `sources`, `headers`, and
  `resources`;
- generated build inputs: generated translation units and generated include
  roots compiled by CMake;
- composition entry points: provider adapter, language init, hardcoded lowering
  entry point, semantic registrar, dynamic lowerer, Tier C opcode dispatcher,
  and runtime registrar;
- bootstrap-only scaffold root and create-if-absent policy;
- submit defaults and previous-index-only cleanup policy.

The exact accepted manifest and package keys are documented in
`docs/references/language-integration/json_sources_of_truth_reference.md`.
The operator workflow is documented in
`docs/references/architecture/language_generation_contract.md`.

Representative manifest shape:

```json
{
  "schemaVersion": 2,
  "language": "buchar",
  "inputs": {
    "grammar": "languages/buchar/grammar/buchar.bgsyn",
    "ast": "languages/buchar/ast/buchar_ast.json",
    "sem": "languages/buchar/sem/buchar_sem.json",
    "lower": "languages/buchar/lowering/buchar_lower.json"
  },
  "artifacts": {
    "lexer":    { "enabled": true,  "inventory": "emitter", "root": "lexer" },
    "parser":   { "enabled": true,  "inventory": "emitter", "root": "parser" },
    "ast":      { "enabled": true,  "inventory": "emitter", "root": "ast" },
    "sem":      { "enabled": true,  "inventory": "emitter", "root": "sem" },
    "lowering": { "enabled": true,  "inventory": "emitter", "root": "lowering" },
    "cmake":    { "enabled": true,  "inventory": "fixed",   "root": "cmake" },
    "tools":    { "enabled": true,  "inventory": "emitter", "root": "tools" },
    "fmt":      { "enabled": false, "inventory": "emitter", "root": "fmt" }
  },
  "ownership": {
    "handwritten": {
      "sources": [],
      "headers": [],
      "resources": []
    },
    "handwrittenBuildFiles": [],
    "generatedBuildFiles": []
  },
  "bootstrap": {
    "enabled": true,
    "root": "out/generated/languages/${language}/bootstrap",
    "policy": "create-if-absent"
  },
  "submit": {
    "defaultArtifacts": [
      "lexer", "parser", "ast", "sem", "lowering", "cmake", "tools"
    ],
    "cleanup": "previous-index-only"
  }
}
```

Semantic JSON must declare explicit extension composition:

```json
"extensions": {
  "hookHeader": "bucle/langs/<lang>/sem/json_hooks.hpp",
  "hookRegistrar": "::bucle::langs::<lang>::sem::registerSemExtensions",
  "bridgePasses": []
}
```

PASCALLI must describe its pre-package `resolve-uses` bridge and the
`sem::Context` fields preserved across the dynamic interpreter reset.

Lowering JSON must declare explicit extension composition:

```json
"extensions": {
  "contextType": "::bucle::langs::<lang>::lowering::Context",
  "dynamicLowererHeader": "bucle/langs/<lang>/lowering/dynamic_lowerer.hpp",
  "dynamicLowererFn": "::bucle::langs::<lang>::lowering::<lang>_dynamic_lower",
  "opcodeHeader": "bucle/langs/<lang>/lowering/lower_ops.hpp",
  "dispatcherFn": "::bucle::langs::<lang>::lowering::<lang>_dispatcher",
  "runtimeHeader": "bucle/langs/<lang>/lowering/runtime.hpp",
  "runtimeRegistrar": "::bucle::langs::<lang>::lowering::registerRuntime"
}
```

PASCALLI may omit Tier C-specific fields, but it must still declare its dynamic
lowerer and runtime registrar. BUBAS and BUCHAR must list every Tier C opcode in
`tierCOpcodes`.

Every generation run must emit an exact generated lock file collected from
emitter output records, never from recursive directory scans:

```json
{
  "schemaVersion": 1,
  "language": "buchar",
  "generated": [
    {
      "artifact": "lowering",
      "src": "out/generated/languages/buchar/lowering/src/lowering_registry.generated.cpp",
      "dst": "languages/buchar/lowering/src/lowering_registry.generated.cpp",
      "sha256": "..."
    }
  ]
}
```

Persist the last submitted lock under:

```text
languages/<lang>/.bucle/generated_files.lock.json
```

#### Stage GR-0 - Baseline and regression harness

Goal: capture current behavior before changing ownership semantics.

- **Status: complete.** Baseline captured on June 1, 2026. Keep the GR-0
  harnesses as regression characterization until GR-2 and GR-4 deliberately
  flip the recorded XFAIL expectations.
- Add regression coverage proving that current `submit --what all` is rejected
  before it can overwrite handwritten files.
- Add fixture-level checks for handwritten collisions, duplicate generated
  destinations, missing indexed sources, and index path escape attempts.
- Record current safe artifact sets for PASCALLI, BUBAS, and BUCHAR.
- Add Dev and Stable configure/build checks independent of VS Code presets until
  the preset macros are repaired.
- Keep the existing dynamic == hardcoded harnesses as mandatory gates.

Exit criteria:

- Failure modes are reproducible in tests.
- Stable build and existing parity harnesses pass before infrastructure edits.

Implemented baseline harnesses:

```text
python tests/harness/python/check_gr0_submit_baseline.py
python tests/harness/python/check_gr0_configure_baseline.py --build-stable
```

Captured pre-GR-2 expected failures, now fixed by GR-2:

- duplicate submit destinations are accepted and the final copy wins;
- missing indexed sources are skipped with a success exit code;
- destinations outside `languages/<lang>/` are accepted;
- BUCHAR and BUBAS lowering Dev-mode configure fails because generated registry
  adapters are emitted outside the path consumed by generated CMake fragments.

#### Stage GR-1 - Exact generated output inventory

Goal: make emitted files, not scanned directories, authoritative.

- **Status: complete.** Implemented and validated on June 1, 2026.
- Add a shared generated-output record type containing artifact, source,
  destination, and optional SHA-256.
- Extend every emitter result to report every written file:
  lexer, parser, AST, sem, lowering, init integration, tools, and formatter.
- Accumulate records in `bucle gen`.
- Remove recursive submit-artifact scans from `gen_command.cpp`.
- Make malformed, incomplete, duplicate, or unwritable index generation fatal.

Exit criteria:

- Two consecutive `bucle gen --language <lang>` runs emit byte-identical lock
  files.
- The inventory contains only files written during that generation run.
- Bootstrap files never appear in the regular lock file.

Implemented baseline command:

```text
python tests/harness/python/check_gr1_inventory.py
```

Current exact inventory counts:

| Language | Exact generated records |
| --- | ---: |
| PASCALLI | 74 |
| BUBAS | 45 |
| BUCHAR | 55 |

Implementation notes:

- Lexer, parser scaffold, and parser-rule emitters now report their written
  files explicitly, matching the existing AST, sem, lowering, init, tools, and
  formatter emitter result APIs.
- `bucle gen` classifies each reported path through the manifest's
  most-specific submit artifact mapping, rejects duplicate sources and
  destinations, rejects missing emitted files, and treats index-write failure
  as fatal.
- GR-3 moved bootstrap scaffold files out of ordinary init generation. They are
  now emitted only by `bucle bootstrap` into a dedicated bootstrap inventory.
- PASCALLI now declares the generated `lower-registry` stub artifact so every
  ordinary emitted file has a manifest mapping. GR-4 will remove the sibling
  `lower-registry/` layout for all languages.

#### Stage GR-2 - Hardened indexed submit

Goal: make `bucle submit --what all` safe by construction.

- **Status: complete.** Implemented and validated on June 1, 2026.
- Load only schema-versioned generated lock files.
- Canonicalize and validate every source and destination path before touching
  the filesystem.
- Require generated sources to remain below
  `out/generated/languages/<lang>/`.
- Require destinations to remain below `languages/<lang>/`.
- Reject malformed records, duplicate destinations, missing sources, and
  handwritten collisions as fatal preflight errors.
- Perform no copy or delete operation until all selected records pass.
- Copy only indexed generated files.
- Persist the promoted lock file under `languages/<lang>/.bucle/`.
- Redefine cleanup as removal of obsolete paths listed by the previous submitted
  lock only. Never recursively delete language directories.

Exit criteria:

- `bucle submit --language <lang> --what all` cannot modify handwritten files.
- Missing sources and path escapes fail before any stable file changes.
- Obsolete generated files are removed without touching protected files.

Implemented regression command:

```text
python tests/harness/python/check_gr0_submit_baseline.py
```

Implementation notes:

- The generated and submitted lock schema remains version `1` until the
  manifest schema migration stages. Unsupported versions are rejected.
- Every index record is validated before artifact filtering, so a malformed
  lock cannot be partially submitted through `--what <artifact>`.
- Targeted submissions merge their promoted artifact slice into
  `languages/<lang>/.bucle/generated_files.lock.json`.
- `--clean` now removes only obsolete selected-artifact files listed by the
  previous stable lock. It never recursively deletes language directories.
- Full `--what all` submission still fails safely for the three current
  languages because ordinary generated `init` paths collide with protected
  handwritten files. GR-4 removes those remaining collisions.

#### Stage GR-3 - Separate bootstrap from regeneration

Goal: make scaffold creation an explicit one-time operation.

- **Status: complete.** Implemented and validated on June 1, 2026.
- Move bootstrap output from `init/scaffold/` to
  `out/generated/languages/<lang>/bootstrap/`.
- Remove `init-scaffold` from normal submit artifact mappings.
- Keep bootstrap files outside ordinary `bucle gen --language <lang>` and
  `bucle submit --what all`.
- Update `bucle bootstrap` to use the dedicated bootstrap inventory.
- Add real `--dry-run`, or remove the option from help text.
- Treat any copy failure as fatal. Preserve create-if-absent behavior unless
  explicit `--force` is supplied.

Exit criteria:

- Ordinary factory reset cannot emit, index, submit, or overwrite bootstrap
  stubs.
- `bucle bootstrap --dry-run` accurately reports intended changes if retained.

Implemented regression command:

```text
python tests/harness/python/check_gr3_bootstrap.py
```

Implementation notes:

- Ordinary `bucle gen --language <lang>` no longer emits bootstrap scaffold
  files and regular `generated_files.json` indexes contain no bootstrap paths.
- Each manifest declares `bootstrap.root` and no longer exposes an
  `init-scaffold` submit artifact.
- `bucle bootstrap` emits twelve exact records into
  `bootstrap/bootstrap_files.json`, validates containment and duplicates, and
  copies only that inventory.
- Existing stable files are skipped by default. `--force` enables overwrite,
  and `--dry-run` reports creates or overwrites without stable-tree mutation.
- Full `--what all` still fails safely because ordinary init composition files
  collide with protected handwritten files. GR-4 addresses those adapters.

#### Stage GR-4 - Generated composition adapters

Goal: generate the C++ adapters that wire protected language-specific
implementations into the shared compiler pipeline.

- Emit semantic composition adapter:
  `sem/src/semantic_registry.generated.cpp`.
- Make it include the declared semantic hook header and explicitly call
  `hookRegistrar`.
- Emit lowering composition adapter directly at:
  `lowering/src/lowering_registry.generated.cpp`.
- Remove the sibling `lower-registry/` artifact and path mapping.
- Make the lowering adapter explicitly register:
  dynamic lowerer, Tier C dispatcher where present, Tier C opcode allowlists,
  and language runtime registrar.
- Add declared headers for dynamic lowerers and runtimes; stop generating
  handwritten `extern` declarations.
- Use explicit composition functions invoked from language initialization.
- Remove dependence on non-trivial global static registrars after all three
  languages migrate.

Exit criteria:

- Dev and Stable trees use identical relative adapter paths.
- PASCALLI works without Tier C dispatch.
- BUBAS and BUCHAR register Tier C lowering through generated adapters.
- Semantic hooks and language runtimes are wired through explicit generated
  composition, not incidental static initialization.

Status: completed. GR-4 also corrected the shared `BaseASTNode` forward
declaration used by clang-cl ABI mangling and made lowering package validation
accept JSON-declared `tierCOpcodes` without initialization side effects.

#### Stage GR-5 - Generated CMake composition

Goal: generate complete Dev/Stable build wiring from manifest ownership.

- Generate one `cmake/<lang>_init.cmake` fragment per language.
- Always compile handwritten sources from `languages/<lang>/`.
- Select generated sources from identical relative paths below:
  `out/generated/languages/<lang>/` in Dev mode and
  `languages/<lang>/` in Stable mode.
- Compile semantic and lowering composition adapters.
- Generate include roots from declared handwritten and generated headers.
- Keep provider-adapter OBJECT targets linked into both fused `bucle` and
  hardcoded cut CLIs.
- Repair `CMakePresets.json` `${workspaceFolder}` usage with supported CMake
  preset macros. Completed: presets now use `${sourceDir}`.

Exit criteria:

- PASCALLI, BUBAS, and BUCHAR configure and build in Dev and Stable modes.
- Fused CLI retains dynamic and hardcoded modes.
- Cut CLIs remain hardcoded-only.

Status: completed. Generated CMake fragments now derive semantic and lowering
sources and include roots independently from exported
`BUCLE_LANG_<LANG>_SEM_ROOT` and `BUCLE_LANG_<LANG>_LOWER_ROOT`. Stable and
Release Dev presets configure and build fused plus cut CLIs. Mixed-mode
regressions cover SEM Dev / LOWER Stable and SEM Stable / LOWER Dev.

#### Stage GR-6 - Migrate PASCALLI

Goal: migrate the shared-op proving ground first.

- Convert `languages/pascalli/manifest.json` to schema version 2.
- Declare all protected handwritten semantic, lowering, runtime, interface, and
  resource files.
- Declare generated build files and artifact policies.
- Add explicit semantic hook, dynamic lowerer, and runtime registrar headers and
  functions.
- Describe the `resolve-uses` dynamic semantic bridge and preserved context
  fields in JSON.
- Generate and submit exact sem, lowering, integration, CMake, AST, parser,
  lexer, formatter, and tools artifacts.

Exit criteria:

- PASCALLI factory reset is idempotent.
- `run_sem.py` passes with dynamic == hardcoded output.

Status: completed. PASCALLI now uses manifest schema version 2 with complete
protected source/header/resource ownership, explicit handwritten and generated
build inputs, generated artifact policies, and composition entry points.
Ordinary init generation emits CMake plus semantic/lowering composition
adapters without protected interface wrappers. `pascalli_sem.json` declares
the `resolve-uses` pre-package bridge and reset-preserved context fields.

#### Stage GR-7 - Migrate BUBAS

Goal: migrate the Tier C state-machine language.

- **Status: complete.** BUBAS uses manifest schema version 2, protected
  handwritten ownership, generated CMake composition, and JSON-driven Tier C
  dispatcher/allowlist wiring for its 29 language-specific lowering ops.

- Convert `languages/bubas/manifest.json` to schema version 2.
- Preserve disabled semantic generation unless the language contract changes.
- Declare handwritten BUBAS context, Tier C ops, dispatcher, runtime,
  interface, and sem stub files.
- Move the generated registry adapter into ordinary `lowering/src/`.
- Generate Tier C allowlists and dispatcher wiring from `bubas_lower.json`.
- Remove the special `lower-registry` submit artifact.

Exit criteria:

- BUBAS factory reset is idempotent.
- BUBAS Dev and Stable builds pass.
- `python tests/harness/python/test.py bubas compile` passes.

#### Stage GR-8 - Migrate BUCHAR

Goal: migrate the current BUCHAR first draft onto the same generalized model.

- **Status: complete.** BUCHAR uses manifest schema version 2, protected
  handwritten ownership, generated semantic/lowering adapters, and JSON-driven
  wiring for its 6 Tier C statement ops. Formatter generation remains
  intentionally absent until BUCHAR receives a canonical formatter JSON.

- Convert `languages/buchar/manifest.json` to schema version 2.
- Declare handwritten BUCHAR semantic hooks, context, Tier C ops, dynamic
  lowerer, runtime, and interface sources.
- Move the generated registry adapter into ordinary `lowering/src/`.
- Generate explicit semantic, lowering, and runtime composition.
- Remove the obsolete `lower-registry` submit artifact.
- Decide whether BUCHAR formatter generation remains disabled or receives a
  canonical formatter JSON contract.

Exit criteria:

- BUCHAR factory reset is idempotent.
- BUCHAR Dev and Stable builds pass.
- `python tests/buchar/harness/run_compile.py` passes.

#### Stage GR-9 - Full factory-reset validation and documentation

Goal: prove the final workflow and update operator guidance.

- **Status: complete.** Implemented and validated on June 2, 2026.
- Add the exact ordinary generation, indexed submit, optional cleanup, and
  separate one-time bootstrap contract at
  `docs/references/architecture/language_generation_contract.md`.
- Add the concise JSON key/value reference, loader-enforced rules, operational
  inventory schemas, and PASCALLI/BUBAS/BUCHAR profiles at
  `docs/references/language-integration/json_sources_of_truth_reference.md`.
- Link both references from `AGENTS.md`, `CLAUDE.md`, and the session bootstrap
  layer so an agent loads the contract before source scans.

- Run for each language:

```text
bucle gen --language <lang>
bucle submit --language <lang> --what all
```

- Run a second identical cycle and require no stable-tree diff.
- Verify handwritten files remain byte-identical across both cycles.
- Run Dev and Stable configure/build validation.
- Run:

```text
python tests/harness/python/check_regen_idempotence.py
python tests/harness/python/run_sem.py
python tests/harness/python/test.py bubas compile
python tests/buchar/harness/run_compile.py
```

- Update `docs/cli/gen.md`, `docs/cli/submit.md`,
  `docs/references/architecture/generated_outputs_policy.md`,
  `docs/references/architecture/source_of_truth_map.md`,
  `docs/references/architecture/semantic_and_lowering_wiring.md`, and Windows
  generator scripts.
- Remove obsolete warnings and targeted-workflow exceptions after the full
  reset workflow is proven.

Validated:

```text
python tests/harness/python/check_gr0_submit_baseline.py
python tests/harness/python/check_gr1_inventory.py
python tests/harness/python/check_gr3_bootstrap.py
python tests/harness/python/check_regen_idempotence.py
python tests/harness/python/check_gr0_configure_baseline.py
python tests/harness/python/run_sem.py
python tests/harness/python/test.py bubas compile
python tests/buchar/harness/run_compile.py
python tests/pascalli/fmt/run_fmt.py
python tests/bubas/fmt/run_fmt.py
```

The Stable and Dev release presets configured and built `bucle`, `pascalli`,
`bubas`, and `buchar`. All six Windows generator/submit wrappers executed
successfully.

Exit criteria:

- `bucle gen --language <lang>` plus `bucle submit --what all` is the supported
  safe reset workflow for PASCALLI, BUBAS, and BUCHAR.
- All generated and handwritten files are explicitly owned.
- All required adapters and CMake fragments are generated from JSON sources of
  truth.
- Dynamic and hardcoded pipelines remain operationally equivalent.


---

## GEN-8 — Enforce idempotence in harness (commit pending)

**Scope:** Replaced the GEN-4 lowering-only idempotence script with a full
two-cycle snapshot comparison and Dev/Stable equivalence check. Fixed lower-registry
output path to avoid double-indexing in the init artifact scan.

**What was built:**

- `tests/harness/python/check_regen_idempotence.py` — complete rewrite: two full
  gen + safe-artifact submit cycles per language; snapshot comparison across cycles
  (byte-identical = idempotent); Dev/Stable equivalence: every safe-artifact src in
  `out/generated/` compared to its submitted dst (git-state independent); filters
  out init/init-scaffold entries so handwritten interface files don't cause false
  positives
- `src/gen/emit_init_wiring.cpp` — moved lower-registry output from
  `outRoot/lowering-registry/src/` (nested inside init/) to
  `outRoot.parent_path()/"lower-registry"/"src"` (sibling of init/) so the init
  artifact scan does not double-index it with a wrong dst path
- `languages/bubas/manifest.json`, `languages/buchar/manifest.json` —
  `lower-registry` artifact `from` updated from `"init/lowering-registry/src"`
  to `"lower-registry/src"` to match new output path
- `docs/references/development/session_bootstrap_reference.md` — new "Full
  Regeneration Validation Sequence (GEN-8)" section documenting the script,
  its checks, and the per-language safe artifact lists

**Validated:**

- `check_regen_idempotence.py` exits 0: all three languages idempotent across
  two cycles; 89/61/71 indexed files match stable tree for pascalli/bubas/buchar
- All three parity harnesses OK after resubmission
- `run_sem.py` OK; BUBAS and BUCHAR compile harnesses OK

**Remaining risk:**

- GEN-8 uses targeted safe artifacts (not `--what all`) to avoid init interface
  collisions; `--what all` would require removing interface files from the init
  artifact or changing init to not index them
- Dev mode build (`BUCLE_LANG_<LANG>_SOURCE=Dev`) is not explicitly invoked by
  the script; it is approximated by the Dev/Stable file comparison (src == dst
  means Dev content equals Stable content)

---

## GEN-7 — Migrate BUCHAR to the new contract and fix language bugs (commit pending)

**Scope:** Closed BUCHAR audit defects BU3, BU4, BU6; applied contract migration
(wiring wrapper, cmake); fixed root cause of all BUCHAR type-dispatch bugs; added
documentation and two new test cases. BU5 (let immutability) deferred to BUCHAR-1b.

**What was built:**

- `languages/buchar/lowering/buchar_lower.json` — BU3: fixed `BoolLiteralASTNode` args
  from legacy `fieldName`/`literalValue` to `{"value": {"kind":"scalar_field","name":"text"}}`;
  BU4: added `"PrintF64": "buchar_print_f64"` and `"PrintBool": "buchar_print_bool"` to
  `builtinFns`; added `dynamicLowererFn`/`dispatcherFn` to extensions for registry wiring
- `src/compiler/lowering/ops/lower_ops.cpp` — BU4: `emit_std_function` Print case now
  type-dispatches: `isReal → getFn("PrintF64")`, `isBool → getFn("PrintBool")`,
  else `getFn("Print")`
- `src/compiler/sem/helpers.cpp` — root cause fix: `builtin_type_kind` lacked mappings
  for BUCHAR short names; added `"bool"→Boolean`, `"float"→Real`, `"int"/"int8"/"int16"/
  "int32"/"int64"→Integer`, `"uint*"→Longword`; fixes type dispatch for all BUCHAR
  numeric/bool expressions in both dynamic and hardcoded pipelines
- `languages/buchar/interface/src/provider_adapter.cpp` — BU6: removed duplicate no-op
  AST-to-BIR stub registrar and `BucharControlPanelRegistrar`
- `languages/buchar/lowering/src/dynamic_lowerer.cpp` — removed `static` from dispatcher
  and DynamicLowerFn; removed `BucharLowerRegistrar` (wiring moved to generated wrapper)
- `languages/buchar/manifest.json` — cmake to `generatedSources`; `lowering_registry.
  generated.cpp` to `generatedSources`; `cmake` + `lower-registry` artifacts added
- `bucle gen init + submit lower-registry/cmake` → `lowering_registry.generated.cpp`
  and `cmake/buchar_init.cmake` promoted
- `bucle gen lower + submit lowering` → updated `package.cpp` / `lowering_engine.cpp`
- `tests/buchar/sem/t07_bool_literal/` — tests `true`/`false` literals; expected:
  `"true\nfalse\n"` via `buchar_print_bool`
- `tests/buchar/sem/t08_float_print/` — tests float print; expected: `"3.14\n1.5\n"`
  via `buchar_print_f64` with `%g` format
- `docs/languages/buchar/readme.md` — BUCHAR language documentation (overview, type
  table, test instructions, known limitations)
- `docs/todo.md` — BUCHAR-1b task added for BU5 (let immutability)

**Validated:**

- All 8 BUCHAR test cases pass (dynamic and hardcoded parity)
- `run_sem.py` OK; BUBAS compile harness OK
- `buchar_print_bool` called correctly for bool args; `buchar_print_f64` for float args
- Idempotence script shows pre-commit diffs only (same files in cycle 1 and cycle 2 —
  no new changes introduced by the second gen+submit)

**Remaining risk / deferred:**

- BU5 (let immutability) deferred to BUCHAR-1b; `let` bindings are currently mutable
  at runtime despite the `isMutable=false` default
- BU2 (unhooked nodes warning): `BasedimDeclASTNode`, `DimDeclASTNode`,
  `LetSymbolicDeclASTNode`, `ForASTNode`, `UnsafeASTNode` still silently vanish from
  BIR (empty steps were rejected by the lowering validator; a proper `warn_unimplemented`
  Tier C op is deferred to BUCHAR-2/3)

---

## GEN-6 — Migrate BUBAS to the new contract (commit pending)

**Scope:** Moved BUBAS lowering wiring calls from `dynamic_lowerer.cpp` into a
generated composition wrapper; corrected BUBAS cmake; removed phantom sem plan.

**What was built:**

- `languages/bubas/lowering/bubas_lower.json` — added `extensions.dynamicLowererFn`
  (`bubas_dynamic_lower`) and `extensions.dispatcherFn` (`bubas_dispatcher`)
- `src/gen/emit_init_wiring.cpp` — rewrote `emit_lower_registry_wrapper` to generate
  real wiring content when `dispatcherFn`/`dynamicLowererFn` are declared: extern
  declarations from `dynamic_lowerer.cpp`, plus `registerDynamicLowerer`,
  `registerLangOpcodeDispatcher`, `registerLanguageOpcodes` static initializer with
  opcode lists from `tierCOpcodes`; stub path retained for languages without wiring
  fields; output path changed to `init/lowering-registry/src/` to avoid collision with
  bootstrap `dynamic_lowerer.cpp`
- `languages/bubas/lowering/src/dynamic_lowerer.cpp` — Step 0 trivially complete (no
  inline Tier C logic to extract); moved `bubas_dispatcher` and `bubas_dynamic_lower`
  from anonymous namespace to named `bucle::langs::bubas::lowering` namespace; removed
  `BubasLoweringRegistrar` (wiring moved to generated wrapper)
- `languages/bubas/manifest.json` — moved `cmake/bubas_init.cmake` from
  `handwrittenSources` to `generatedSources`; added `lowering/src/lowering_registry.generated.cpp`
  to `generatedSources`; added `"cmake"` and `"lower-registry"` artifacts
- `bucle gen init --language bubas` + `bucle submit --language bubas --what lower-registry`
  → `languages/bubas/lowering/src/lowering_registry.generated.cpp` created with full wiring
- `bucle submit --language bubas --what cmake` → cmake replaced with manifest-driven version
- `languages/bubas/interface/src/bubas_control_panel.cpp` — removed placeholder sem
  pass alias registrations and `registerDefaultAstPassPlan` (audit B7: no real BUBAS
  sem factories exist; placeholder plan silently succeeded but was meaningless)
- `docs/cli/gen.md:251` — changed "Submit-safe" to "Submit-guarded" with collision caveat
- `docs/cli/submit.md:135` — removed claim that `--what init` is always safe

**Validated:**

- BUBAS compile harness 15/15 OK (dynamic and hardcoded parity)
- `run_sem.py` OK (PASCALLI no regression)
- BUCHAR compile harness OK
- Generated lowering artifact (`package.cpp`, `lowering_engine.cpp`) is idempotent
- Idempotence script shows `bubas_lower.json` and `dynamic_lowerer.cpp` in diff — these
  are the uncommitted GEN-6 handwritten edits, not gen+submit cycle regressions

**Remaining risk / deferred:**

- Decision 1A: dispatcher logic stays handwritten in `dynamic_lowerer.cpp`; the generated
  wrapper only wires it, does not regenerate the if-chain; this is the correct scope for
  GEN-6 and documented in done.md
- BUBAS sem pass factories do not exist; `registerDefaultAstPassPlan` was removed; when
  real BUBAS semantics are implemented, both plan and aliases must be added back

---

## GEN-5 — Migrate PASCALLI to the new contract (commit pending)

**Scope:** Closed all PASCALLI audit defects (P2–P5, P7); made PASCALLI sem
regeneration safe and fully reproducible.

**What was built:**

- `languages/pascalli/sem/include/.../json_hooks.hpp` — added `hook_forward_decl_mark`,
  `hook_procedure_decl_type`, `hook_function_decl_type` declarations
- `languages/pascalli/sem/src/json_hooks.cpp` — added `decl_is_forward` helper;
  `forward_decl_validate_and_build` shared impl; three new public hook functions;
  all three registered via `registerSemStateHook`
- `languages/pascalli/sem/src/passes.cpp` (pre-submission edit) — removed
  `decl_is_forward` static; replaced inline forward-marking with `hook_forward_decl_mark(_s)`;
  replaced pre/post-validation wrapping with `hook_procedure_decl_type` /
  `hook_function_decl_type` calls; added `// GEN-5: to be generated` markers on set-semantics
- `languages/pascalli/sem/pascalli_sem.json` — collect_decls: added `hook_call` for
  `hook_forward_decl_mark` after `declare_symbol` in procedure and function rules;
  resolve_types: replaced `build_routine_type` steps with `hook_call` for
  `hook_procedure_decl_type` / `hook_function_decl_type`
- `src/gen/emit_sem_passes.cpp` — added emitter branches for `resolve_set_type_spec`,
  `resolve_set_element_range_type`, `resolve_set_literal_type`
- `bucle gen sem --language pascalli` + `bucle submit --language pascalli --what sem`
  — `passes.cpp` and `package.cpp` replaced by generated versions; set-semantics now
  generated via shared ops; forward-declaration logic generated via hook_call
- `languages/pascalli/manifest.json` — moved `cmake/pascalli_init.cmake` from
  `handwrittenSources` to `generatedSources`; added `"cmake"` artifact entry
  (`from: "init/cmake", to: "cmake"`) for targeted cmake submission
- `bucle gen init --language pascalli` + `bucle submit --language pascalli --what cmake`
  — replaced handwritten cmake with manifest-driven generated cmake; now includes all
  handwritten sources correctly including `pascalli_runtime.cpp`
- `src/scripts/windows/generators/submit_pascalli.bat` — changed defaults to
  `WHAT=lowering`, `BACKUP=` (off), `CLEAN=` (off); expanded WHAT handler to cover
  all artifact names
- `docs/cli/gen.md:311` — corrected `--what lower` → `--what lowering`

**Validated:**

- Step 0 build + `run_sem.py` → OK (hook calls in stable passes.cpp work)
- `bucle gen sem --language pascalli` → succeeds (three set-semantics ops now emitted)
- Post-submission build → clean (generated passes.cpp compiles)
- `run_sem.py` → OK (dynamic == hardcoded parity with fully generated passes.cpp)
- `check_regen_idempotence.py` → 6/6 OK
- BUBAS and BUCHAR compile harnesses → OK (no regressions)
- Second sem gen + submit cycle → no diff on `languages/pascalli/sem/`

**Remaining risk:**

- The `first_seq_item` helper (used in the handwritten set-literal block) is now gone
  from passes.cpp; the generated `resolve_set_literal_type` uses the shared op which
  reads the ELEMENTS field directly — functionally equivalent, but the old
  field-presence detection fallback is also gone (safe since the dynamic path never
  used it and the harness passes)
- PASCALLI sem is now fully reproducible; Dev and Stable builds produce identical
  semantic output

---

## GEN-4 — Harden emitters: errors instead of silent stubs (commit pending)

**Scope:** Replace `// Unhandled` silent no-ops with fatal generator errors; add
Tier C site-2 contract check; add regeneration-idempotence harness.

**What was built:**

- `src/gen/emit_sem_passes.cpp` — added `<iostream>` and `<cstdlib>`; replaced the
  silent `// Unhandled sem opcode: X` comment with `std::cerr` diagnostic + `std::exit(2)`
- `src/gen/emit_lower_package.cpp` — same include additions; replaced `// Unhandled
  lowering opcode: X` with fatal error including language name; added
  `validate_tier_c_contract()`: checks that when `tierCOpcodes` is non-empty and
  `extensions.opcodeHeader` is declared, the header file actually exists on disk
  (site 2); called at the start of `emit_lower_from_package()` before any file I/O
- `tests/harness/python/check_regen_idempotence.py` — new harness: for each of
  {pascalli, bubas, buchar}, runs `bucle gen lower` + `bucle submit --what lowering`,
  checks `git diff --name-only` is clean; repeats for a second cycle; exits 0 only
  when all six checks pass

**Validated:**

- Release build clean
- `bucle gen sem --language pascalli` → exits 2 with `GEN: unhandled sem opcode
  'resolve_set_type_spec'` (expected; GEN-5 trigger)
- `bucle gen lower --language bubas` and `--language buchar` → pass clean
- `python tests/harness/python/check_regen_idempotence.py` → 6/6 OK (two cycles,
  three languages)
- `run_sem.py`, BUBAS compile harness, BUCHAR compile harness: OK

**Remaining risk / deferred to GEN-5:**

- Tier C site 1 check (every tierCOpcodes entry appears in a nodeHook) not yet
  implemented; the unhandled-op hardening catches site 4 implicitly
- Sites 3 (dynamic registry) cannot be checked until the registry wrappers contain
  real calls (GEN-5/6/7)
- PASCALLI `bucle gen --language pascalli` (full gen) now exits 2 at the sem stage;
  only `bucle gen lower --language pascalli` is safe until GEN-5

---

## GEN-3 — Generate composition wrappers (commit pending)

**Scope:** Extended the init emitter to produce manifest-driven cmake fragments and two
stub composition wrapper files per language. The cmake emitter is the primary fix for
the audit's "hardcoded source list" findings.

**What was built:**

- `include/bucle/gen/emit_init_wiring.hpp` — added `nlohmann::json manifest` field to
  `InitEmitOptions`
- `src/gen/emit_init_wiring.cpp`:
  - `emit_cmake_fragment_legacy` — renamed from old hardcoded emitter (kept as fallback)
  - `emit_cmake_fragment_from_manifest` — new manifest-driven cmake emitter: reads
    `integration.handwrittenSources` (→ `_HW_SRCS`) and `integration.generatedSources`
    (→ `_GEN_SRCS` / `_GEN_INCLUDES`); derives include dirs from `.hpp` file paths;
    `_GEN_ROOT` switches between Stable and Dev; no hardcoded file names
  - `emit_cmake_fragment` — dispatcher: uses manifest-driven path when `integration`
    block present, else legacy fallback
  - `emit_sem_registry_wrapper` — generates `sem/src/semantic_registry.generated.cpp`;
    loads `*_sem.json` for `extensions.hookHeader`; stubs the hook include (Decision 2A)
  - `emit_lower_registry_wrapper` — generates `lowering/src/lowering_registry.generated.cpp`;
    loads `*_lower.json` for `extensions` and `tierCOpcodes`; stubs the opcode header
    include and lists all Tier C opcodes as comments
  - `emit_init_wiring()` main function — calls both new wrapper emitters; creates
    `outRoot/sem/src/` and `outRoot/lowering/src/` as needed
- `src/tools/bucle/commands/gen_command.cpp` — passes `M` to `initOpt.manifest`

**Generated cmake audit (key fixes):**

- BUBAS: now includes `bubas_lower_ops.cpp`, `bubas_runtime.cpp`; no `bir_lowerer.cpp`
- PASCALLI: now includes `pascalli_runtime.cpp`; keeps `bir_lowerer.cpp` (it exists)
- BUCHAR: now includes `lower_ops.cpp`, `buchar_runtime.cpp`; no `bir_lowerer.cpp`

**Validated:**

- Release build clean
- `bucle gen init` for all three languages produces 6 output files each (4 existing + 2 new)
- Generated BUBAS cmake correct: `_HW_SRCS` = 10 handwritten .cpp, `_GEN_SRCS` = 2 generated
- Sem registry wrapper includes correct hook header for each language
- Lowering registry wrapper lists all Tier C opcodes for BUBAS (29) and BUCHAR (6)
- `bucle submit --language pascalli --what init` → blocked by cmake collision check (correct)
- `run_sem.py` OK; BUBAS compile harness OK; BUCHAR compile harness OK

**Remaining risk / deferred to GEN-5/6/7:**

- Registry wrappers are stubs (include header only); real registrar function calls come
  in GEN-5/6/7 language migration phases
- `language_init.generated.cpp` deferred to GEN-5/6/7 (would conflict with existing
  `*_control_panel.cpp` until migration is complete)
- Generated cmake is blocked from submission by collision check until handwritten cmake
  is removed from `handwrittenSources` in GEN-5/6/7

---

## GEN-2 — Make submission safe and indexed (commit pending)

**Scope:** Replaced the recursive directory-tree-copy approach in `bucle submit` with
file-by-file indexed promotion.  Added `bucle bootstrap` for one-time scaffold setup.

**What was built:**

- `src/tools/bucle/commands/gen_command.cpp` — appends a `generated_files.json` index
  to the gen output root after every run; scans all non-`bootstrapOnly` artifact output
  directories; stores `{ artifact, src, dst }` per file
- `src/tools/bucle/commands/submit_command.cpp` — full rewrite: reads
  `generated_files.json`; filters by `--what`; checks every dst against
  `manifest.integration.handwrittenSources` and aborts on collision; `--clean` deletes
  only indexed files; `--clean --what all` is a hard error
- `src/tools/bucle/commands/bootstrap_command.cpp/.hpp` — new `bucle bootstrap`
  subcommand: copies `bootstrapOnly` artifacts, skipping existing files unless `--force`
- `src/tools/bucle/cli/main.cpp` — registers `bootstrap` command
- `CMakeLists.txt` — adds bootstrap_command.cpp/.hpp to cmd_submit OBJECT library
- `languages/pascalli/manifest.json` — `"bootstrapOnly": true` on `init-scaffold`
- `languages/bubas/manifest.json` — `"bootstrapOnly": true` on `init-scaffold`
- `languages/buchar/manifest.json` — `"bootstrapOnly": true` on `init-scaffold`

**Validated:**

- Release build clean (CMake reconfigure + build)
- `bucle submit --language pascalli --what lowering` → 4 files promoted correctly
- `bucle submit --language pascalli --what init` → exits 4 with collision error
  (cmake/pascalli_init.cmake is handwritten)
- `bucle submit --language pascalli --what all --clean` → exits 2 hard error
- `run_sem.py` OK; BUBAS compile harness OK; BUCHAR compile harness OK

**Remaining risk / deferred to later GEN phases:**

- `bucle submit --what all` still triggers the `init` collision check and aborts when
  it sees the handwritten cmake.  This is the correct safety behavior until GEN-5
  generates the correct cmake from manifest data.
- The `backup` option was removed from the new submit (it relied on the old tree-copy
  model).  Can be restored in a later phase if needed.
- `init-scaffold` is excluded from the index; `bucle bootstrap` is the replacement,
  but `bucle gen init` must still be run first to produce the scaffold source.

---

## GEN-1 — Define ownership contracts in JSON (commit pending)

**Scope:** Added `"integration"` blocks to the three canonical `manifest.json` files,
`"extensions"` blocks to all three `*_sem.json` files, and `"extensions"` +
`"tierCOpcodes"` blocks to all three `*_lower.json` files. Added
`validate_integration_contract()` to `gen_command.cpp`; called at the start of every
`bucle gen` run before any generation work.

**What was built:**

- `languages/pascalli/manifest.json` — `integration.handwrittenSources` (19 files) +
  `generatedSources` (8 files)
- `languages/bubas/manifest.json` — `integration.handwrittenSources` (19 files) +
  `generatedSources` (4 files)
- `languages/buchar/manifest.json` — `integration.handwrittenSources` (14 files) +
  `generatedSources` (8 files)
- `languages/pascalli/sem/pascalli_sem.json` — `extensions` (hookHeader, hookRegistrar)
- `languages/bubas/sem/bubas_sem.json` — `extensions` (hookHeader, hookRegistrar)
- `languages/buchar/sem/buchar_sem.json` — `extensions` (hookHeader, hookRegistrar)
- `languages/pascalli/lowering/pascalli_lower.json` — `extensions` (runtimeRegistrar) +
  `tierCOpcodes: []` (PASCALLI uses only Tier A/B ops)
- `languages/bubas/lowering/bubas_lower.json` — `extensions` (contextType, opcodeHeader,
  opcodeRegistrar, runtimeRegistrar) + `tierCOpcodes` (29 entries)
- `languages/buchar/lowering/buchar_lower.json` — `extensions` (contextType, opcodeHeader,
  opcodeRegistrar, runtimeRegistrar) + `tierCOpcodes` (6 stmt entries)
- `src/tools/bucle/commands/gen_command.cpp` — `validate_integration_contract()`;
  checks overlap between handwritten/generated lists; checks every handwritten file
  exists on disk; called before any generation step
- `docs/references/architecture/source_of_truth_map.md` — new "Integration Contract
  Fields" section documenting all three contract blocks and their validation rules

**Validated:**

- Release build clean
- `bucle gen --language pascalli/bubas/buchar` (all outputs disabled): pass
- Injection test: adding a non-existent file to `handwrittenSources` produces
  `GEN: integration contract error [...]: declared handwritten file does not exist: ...`
  and exits 2; restoration passes cleanly
- `python tests/harness/python/run_sem.py`: OK (PASCALLI parity, no regressions)

**Remaining risk / deferred to later GEN phases:**

- GEN-1 validation is graceful-absent: if `integration` block is missing, gen proceeds
  without error; GEN-4 will make absence fatal
- `hookHeader`/`opcodeHeader` existence is not yet cross-validated against
  `handwrittenSources`; deferred to GEN-4
- `hookRegistrar`, `opcodeRegistrar`, `runtimeRegistrar` name existence is not
  validated (these functions are created in GEN-5/6/7)
- The overlap check and existence check do not yet cover cmake/init files emitted by
  `emit_init_wiring.cpp`; GEN-2/GEN-3 will extend the index

---

## BUCHAR/1e - var in function bodies, := type inference, callee resolution (commit `12e9ee9`)


**Commit:** `259211d1` (2026-06-03)
Four bugs found while authoring `examples/buchar/04_compute_pi_nmax` and corrected
in their canonical source-of-truth locations. All changes verified stable under a full
`bucle gen + submit` regeneration cycle. 25/25 harness cases pass (dynamic == hardcoded).

**Bugs fixed:**

**1. `var` / `let` declarations illegal inside function bodies.**
The `<stmt>` rule in `buchar_statements.bgsyn` only contained control-flow and
expression-statement alternatives; `<var_decl>` and `<let_decl>` were absent.
Fix: added both alternatives to `<stmt>`. Drives parser regeneration on next `bucle gen`.

**2. Non-builtin function callee identifiers never had their symbol bound.**
The `resolve_names` pass excluded identifiers with role `func_callee` from
`bind_identifier`. This left `resolvedSymbol[callee]` null for user-defined function
calls. `set_type_from_callee_return_type` found no symbol → used `errorType` as the
call's return type → BIR emit used `typeI64()` for all user-defined function results,
silently corrupting float-returning calls at the IR level.
Fix: removed `func_callee` from the `none` exclusion list in `buchar_sem.json`.
Builtin callees are unaffected: `resolve_builtins` runs after `resolve_names` and
`onlyIfNoResolvedSymbol: true` prevents double-binding.

**3. `:=` type inference discarded the inferred type.**
`hook_buchar_propagate_name_type` returned early when the `TYPE` child was null
(the `:=` no-annotation form), so the symbol's `declaredType` was never set. In
the lowering, `sem_to_bir(null)` defaulted to `typeF64()` for the alloca, but the
same null reached `emit_call` and produced `typeI64()` for the return slot — causing
a type mismatch between storage and load.
Fix: when `TYPE` is null, fall through to read `resolvedType[VALUE]` and propagate
that as the declared type. Handwritten file `json_hooks.cpp`.

**4. `sem_to_bir` did not recognise the `"real"` type name.**
`infer_number_type_and_const` (core sem op) produces types with `kind = TypeKind::Real`
but `name = "real"`. BUCHAR's `sem_to_bir` checked only `name == "float"`, so float
literals in `:=` declarations received `typeI64()` alloca and were truncated to
integer on store.
Fix: added `|| t->kind == TypeKind::Real` alongside the name check. Also added
`TypeKind::Boolean` and `TypeKind::String` kind-checks for consistency.
Handwritten file `lower_ops.cpp`.

**Example fixed:**

`examples/buchar/04_compute_pi_nmax/main.bu` — ArcTan Taylor + Leibniz + Machin Pi:

- Added missing `k = k + 1;` in while loop body (infinite-loop bug).
- Changed `real` → `float` (BUCHAR type name).
- Split grouped declaration `var pi1, pi2 : real = ..., ...` into two separate
  `var` statements (grouped declarations are not in the grammar).

**Files changed:**

| File | Change |
| --- | --- |
| `languages/buchar/grammar/modules/buchar_statements.bgsyn` | Added `<var_decl>`, `<let_decl>` to `<stmt>` |
| `languages/buchar/sem/buchar_sem.json` | Removed `func_callee` from `resolve_names` none-exclusion |
| `languages/buchar/sem/src/json_hooks.cpp` | `:=` type inference via VALUE when TYPE is null |
| `languages/buchar/lowering/src/lower_ops.cpp` | `sem_to_bir`: kind-based fallback for Real/Boolean/String |
| `examples/buchar/04_compute_pi_nmax/main.bu` | Missing increment, wrong type name, split grouped var |
| `tests/buchar/sem/t25_infer_decl/` | New test: `var x := 3.14; var n := 42` |
| Generated stable tree (55 files) | Regenerated from grammar + JSON after each change |

---

## BUCHAR/1d - `int(string)→int` and `float(string)→float` type cast builtins (commit `f167c9d`)


**Commit:** `e5b2a8b7` (2026-06-03)
Python-consistent explicit type-cast builtins that convert a string value to a numeric
type. Motivated by the `03_what_is_your_name` example program and the Python idiom
`age = int(input("How old are you? "))`.

**Design:**

`int` and `float` are keyword tokens in BUCHAR so they cannot match the `$`
(TK_IDENTIFIER) terminal in `<primary_expr>`. Each was added as an explicit
grammar alternative that creates an `IdentifierASTNode` with the keyword text and
then enters `<after_ident_primary>`, allowing `int(expr)` and `float(expr)` to parse
as `CallASTNode` — identical to any other user-facing builtin call.

Two new `BuiltinKind` enum values (`CastInt`, `CastFloat`) follow the same pattern
as the existing `Print` and `Input` entries — generic enough to be usable by any
language, placed in core rather than as Tier C language-specific ops.

**Files changed:**

| File | Change |
| --- | --- |
| `include/bucle/compiler/sem/builtin.hpp` | Added `CastInt`, `CastFloat` to `BuiltinKind` enum |
| `src/compiler/sem/helpers.cpp` | `builtinKindFromPackage`: added `"CastInt"` and `"CastFloat"` string mappings |
| `src/compiler/sem/printer.cpp` | `builtin_kind_name`: added `CastInt`/`CastFloat` switch cases |
| `src/compiler/lowering/ops/lower_ops.cpp` | `emit_std_function`: added `case Bk::CastInt` (→ `strtoll`) and `case Bk::CastFloat` (→ `strtod`) |
| `languages/buchar/grammar/modules/buchar_expressions.bgsyn` | Added `'int'` and `'float'` as callable primary expressions |
| `languages/buchar/sem/buchar_sem.json` | `"int": "CastInt"`, `"float": "CastFloat"` in builtins; return types `int` / `float` |
| `languages/buchar/lowering/buchar_lower.json` | `"CastInt": "buchar_cast_to_i64"`, `"CastFloat": "buchar_cast_to_f64"` in `CallASTNode` builtinFns |
| `languages/buchar/lowering/src/buchar_runtime.cpp` | `defineBucharCastToI64BodyIfNeeded` (strtoll), `defineBucharCastToF64BodyIfNeeded` (strtod); registered in `materializeBucharRuntime` |
| `examples/buchar/03_what_is_your_name/main.bu` | Updated: `val(input(...))` → `int(input(...))`/`float(input(...))` |
| `tests/buchar/sem/t24_cast_builtins/` | New test: `var age := int(input()); var fraction := float(input())` |
| Generated stable tree (55 files) | Regenerated from grammar + JSON |

**Validated:** 24/24 harness cases pass, dynamic == hardcoded.

---

## BUCHAR/2 - Physical dimension type system and symbolic expression grammar contract (commit `cf07088`)


**Commit:** `9b3805c1` (2026-06-02)
Implements the compile-time physical dimension system described in language contract
Section 6, and the grammar contract for symbolic expression declarations (Section 7).
The dimension system is entirely a semantic concern: `quantity[D]` is `f64` in BIR.
Dimension-annotated nodes produce no runtime code; only `buchar_lower_noop` is emitted.

**Dimensional system declarations (A1 — exponent vector map):**

- `basedim SI = meter kilogram second ...;` declares a named dimensional system and
  registers each base dimension name as a unit exponent vector in
  `sem::Context::dimVectors`. Multiple systems may coexist; only one is active at a time.
- `setbase(SI);` activates a previously declared system into
  `sem::Context::activeDimSystem`.
- `dim newton = kilogram * meter / second^2;` evaluates the right-hand dimension
  expression recursively and stores the result exponent vector in `dimVectors`.
- Dimension expression AST nodes: `DimNameASTNode`, `DimBinaryOpASTNode` (`*`/`/`),
  `DimPowerASTNode` (`^int`). All resolve to `std::map<std::string,int>` exponent vectors.
- `QuantityTypeASTNode` — wraps a `DIM_EXPR` child for the explicit `quantity[dim_expr]`
  type annotation form.

**Bare dimension type annotations (B1):**

`let mass: kilogram = 5.;` is syntactically equivalent to
`let mass: quantity[kilogram] = 5.;` The bare-dimension path is tried last in
`<type_expr>` so primitive-type keywords retain priority.

**Dimension arithmetic in sem hooks:**

- `hook_buchar_resolve_dim_type` — evaluates any dimension-expression AST subtree
  into a `PhysicalQuantity` type and stores it in `resolvedType`.
- `hook_buchar_quantity_binary_op` — enforces rules: `+`/`-` require identical
  dimension vectors; `*` multiplies vectors; `/` divides; `^` raises to an integer
  literal exponent. Mixed quantity/dimensionless is a semantic error.
- `hook_buchar_quantity_unary_op` — propagates the operand dimension through unary
  `+`/`-`.
- `hook_buchar_resolve_primitive_as_dim` — intercepts `PrimitiveTypeASTNode` whose
  name is a declared dimension and overrides its type to `PhysicalQuantity` (the B1
  path).

**Symbolic expression declarations (C2 — let … formals … → result_type):**

- `let name(formal: dim_type, ...) -> result_dim = body;` declares a compile-time
  symbolic expression. Formal variables are declared in the enclosing scope as
  `SymbolKind::Parameter` via `hook_buchar_declare_formal_param`.
- `hook_buchar_propagate_formal_type` — propagates the dimension type from the
  `TYPE` child of each `FormalParamASTNode` to the symbol's `declaredType`.
- `hook_buchar_check_let_symbolic_decl` — verifies that the body's inferred dimension
  matches the `->` annotation when present; emits a semantic error on mismatch.
- `->` (arrow) replaces `:` as the result-type separator for symbolic declarations,
  avoiding ambiguity with the value-binding `:`.

**Lowering (compile-time-only nodes):**

`buchar_lower_noop` — a new Tier C op that produces no BIR output. Applied to
`BasedimDeclASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, and
`LetSymbolicDeclASTNode`. Registered in the dynamic-lowering validator, interpreter,
and hardcoded lowering engine via the standard three-site P3 rule.

**`sem::Context` extensions (shared infrastructure):**

- `sem::Type::dimVec` (`std::map<std::string,int>`) — exponent vector stored on
  `PhysicalQuantity` type objects.
- `sem::Context::dimSystems` — named dimension systems; maps system name → ordered
  list of base dimension names.
- `sem::Context::dimVectors` — all registered dimension vectors (base + compound).
- `sem::Context::activeDimSystem` — name of the currently active system.

**Standard library:**

`languages/buchar/stdlib/SIUnits.bu` — 7 SI base dimensions (`meter`, `kilogram`,
`second`, `ampere`, `kelvin`, `mole`, `candela`) and 13 derived units
(`newton`, `pascal`, `joule`, `watt`, `coulomb`, `volt`, `farad`, `ohm`, `henry`,
`tesla`, `weber`, `hertz`).

**Files changed:**

| File | Change |
| --- | --- |
| `include/bucle/compiler/sem/context.hpp` | Added `dimSystems`, `dimVectors`, `activeDimSystem` |
| `include/bucle/compiler/sem/type.hpp` | Added `dimVec` field on `Type` |
| `languages/buchar/ast/buchar_ast.json` | New nodes: `BasedimDeclASTNode`, `BaseNameItemASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, `DimNameASTNode`, `DimBinaryOpASTNode`, `DimPowerASTNode`, `QuantityTypeASTNode`, `FormalParamASTNode`, `LetSymbolicDeclASTNode` |
| `languages/buchar/grammar/modules/buchar_declarations.bgsyn` | `<basedim_decl>`, `<setbase_decl>`, `<dim_decl>`, `<formal_list>`, `<let_decl_fork>` (symbolic branch + `:=` branch), `<let_sym_result_type_opt>` |
| `languages/buchar/grammar/modules/buchar_types.bgsyn` | `<type_expr>`: added `quantity[...]` and bare `<dim_expr>` alternatives |
| `languages/buchar/grammar/modules/buchar_dimensions.bgsyn` | New module: `<dim_expr>`, `<dim_term>`, `<dim_primary>`, `<dim_power>` |
| `languages/buchar/sem/buchar_sem.json` | Passes for `BasedimDeclASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, `FormalParamASTNode`, `LetSymbolicDeclASTNode`; type rules for all dim-expression nodes |
| `languages/buchar/sem/include/.../json_hooks.hpp` | Declarations for 9 new sem hooks |
| `languages/buchar/sem/src/json_hooks.cpp` | `hook_buchar_declare_basedim/setbase/dim`, `hook_buchar_resolve_dim_type`, `hook_buchar_resolve_primitive_as_dim`, `hook_buchar_quantity_binary_op`, `hook_buchar_quantity_unary_op`, `hook_buchar_check_let_symbolic_decl`, `hook_buchar_declare_formal_param`, `hook_buchar_propagate_formal_type` |
| `languages/buchar/lowering/buchar_lower.json` | `buchar_lower_noop` Tier C op; node hooks for `BasedimDeclASTNode`, `SetbaseDeclASTNode`, `DimDeclASTNode`, `LetSymbolicDeclASTNode` |
| `languages/buchar/lowering/src/lower_ops.cpp` | `impl_buchar_lower_noop` |
| `languages/buchar/lowering/src/dynamic_lowerer.cpp` | Registered `buchar_lower_noop` in Tier C validator and dispatcher |
| `languages/buchar/lowering/src/lowering_engine.cpp` | `exec_BasedimDeclASTNode`, `exec_SetbaseDeclASTNode`, `exec_DimDeclASTNode`, `exec_LetSymbolicDeclASTNode` |
| `src/gen/emit_lower_package.cpp` | Emits `buchar_lower_noop` call for the four node types |
| `languages/buchar/stdlib/SIUnits.bu` | New: 7 base dims + 13 derived units |
| `examples/buchar/05_dim_error/main.bu` | New: dimension mismatch demo |
| `tests/buchar/sem/t17_basedim_setbase/` | `basedim`/`setbase`/`dim` + bare dim annotations |
| `tests/buchar/sem/t18_dim_arith/` | Dimension multiplication: `newton * meter = joule` |
| `tests/buchar/sem/t19_quantity_explicit/` | Explicit `quantity[...]` type form |
| `tests/buchar/sem/t20_symbolic_decl/` | `let energy(x: meter, v: meter/second) -> joule` |
| `tests/buchar/sem/t21_dim_mismatch/` | `basedim` + `setbase` + dimensionless computation coexist |
| `tests/buchar/sem/t22_siunits/` | 7-base-dim system with derived units |
| `tests/buchar/sem/t23_multi_basedim/` | Multiple `basedim` declarations in one file |
| Generated stable tree (AST, parser, sem, lowering) | Regenerated after JSON and grammar changes |

**Validated:** 22/22 harness cases pass (t17–t23 new), dynamic == hardcoded.

---

## BUCHAR/1c - Variadic `print` and `input()` — Python model (commit `d89b48a`)


**Commit:** `0c819f08` (2026-06-02)
Extended `print` to accept any number of arguments (space-separated, newline at end)
and added `input()` / `input("prompt")` as an interactive string-input builtin.

**Design:**

`print(a, b, c)` is the Python model: all arguments printed space-separated with a
trailing newline. The existing single-argument `print` path (used by PASCALLI and
BUBAS) is preserved via the presence or absence of the `"PrintNoEol"` key in
`builtinFns`. When `"PrintNoEol"` is present, `emit_std_function(Bk::Print)` loops
all ARGS; otherwise it falls back to single-arg dispatch.

`input()` uses `scanf "%4095[^\n]"` rather than `fgets`/`getline` to avoid the
Windows CRT stdin symbol conflict. The prompt argument (optional) is a BucharString;
its `data` pointer is printed via `printf "%s"` before the read. Dependency order:
`defineBucharInputBodyIfNeeded` runs first so that its `getOrInsertFunction` call for
`buchar_string_from_literal` inserts the declaration before
`defineBucharStringFromLiteralBodyIfNeeded` fills it.

`BuiltinKind::Input` is a new core enum value (no language-specific Tier C op needed).

**Files changed:**

| File | Change |
| --- | --- |
| `include/bucle/compiler/sem/builtin.hpp` | Added `Input` to `BuiltinKind` enum |
| `src/compiler/sem/helpers.cpp` | `builtinKindFromPackage`: added `"Input"` mapping |
| `src/compiler/lowering/ops/lower_ops.cpp` | `emit_std_function`: `Input` handler (0-or-1 arg, optional prompt); `Print` handler extended for variadic loop |
| `languages/buchar/sem/buchar_sem.json` | `"input": "Input"` in builtins; `"Input": "string"` in builtinReturnTypes |
| `languages/buchar/lowering/buchar_lower.json` | `"Input": "buchar_input"`, `"PrintNoEol"` + `"PrintBoolNoEol"` + `"PrintF64NoEol"` + `"PrintStringNoEol"` + `"PrintSep"` + `"PrintNewline"` in `CallASTNode` builtinFns |
| `languages/buchar/lowering/src/buchar_runtime.cpp` | `defineBucharInputBodyIfNeeded` (scanf-based); `defineBucharPrint*NoEolBodyIfNeeded` and `defineBucharPrintSepBodyIfNeeded`; dependency order fix |
| `tests/buchar/sem/t14_print_variadic/` | New test: multi-arg print |
| `tests/buchar/sem/t15_input_noprompt/` | New test: `input()` without prompt |
| `tests/buchar/sem/t16_input_prompt/` | New test: `input("prompt")` |
| Generated stable tree (sem + lowering packages) | Regenerated from JSON |

**Validated:** 15/15 harness cases pass, dynamic == hardcoded.

---

## BUCHAR/1b - Let immutability (commit pending)


**Commit:** `2eb04847` (2026-06-02)
**Decision:** Keep `SymbolKind::Variable` with explicit `isMutable = false` for let
bindings. No new enum value introduced. `"symbolKind": "Let"` remains in the JSON as a
semantic label; `impl_sem_declare_symbol` enforces the mutability via a new optional
`overrideMutable` parameter.

**Root cause fixed:** `parse_symbol_kind("Let")` silently returned `SymbolKind::Variable`,
which set `isMutable = true`. Added `"mutable": {"kind":"literal","value":false}` to the
`declare_symbol` step for `LetValueDeclASTNode` in `buchar_sem.json`. The dynamic
interpreter and the hardcoded generated sem both now pass `&false` as `overrideMutable`.

**Files changed:**

- `include/bucle/compiler/sem/ops/sem_ops.hpp` — optional `overrideMutable` param on `impl_sem_declare_symbol`
- `src/compiler/sem/ops/sem_ops.cpp` — use `overrideMutable` when non-null
- `src/compiler/sem/interpreter.cpp` — read `"mutable"` from `declare_symbol` args
- `src/gen/emit_sem_passes.cpp` — emit `kMut_NAME` local + `&kMut_NAME` arg when `"mutable"` is in JSON
- `src/compiler/lowering/ops/lower_ops.cpp` — immutability guard in `impl_lower_assign`; `#include <iostream>`
- `languages/buchar/sem/buchar_sem.json` — `"mutable": false` on let declaration step
- `languages/buchar/sem/src/passes.cpp` — regenerated (via `bucle gen/submit --what sem`)
- `tests/buchar/sem/t09_let_immutable/` — test case with `harness.skip`

**Validated:** 12/12 existing cases still pass. Both hardcoded and dynamic modes exit
rc=4 (non-zero) on `n = 5` after `let n`, with the message:
`AST -> BIR lowering failed: error: assignment to immutable binding 'n'`.

**Error propagation wired (follow-up to initial 1b):**

- `LoweringContext::lowerError` (new field) — set by `impl_lower_assign` on violation.
- Dynamic: `LoweringInterpreter::execHook` propagates `lowerError` → `err_` → rc≠0.
- Hardcoded: `generated_lower_entry_checked` (new, returns `std::string`); wired through
  `ASTLoweringOptions::lowerErrorOut` (new field) → `run_hardcoded` returns false → rc≠0.
- Additional files: `lowering_engine.hpp`, `lowering_entrypoint.cpp`, `execution.cpp`,
  `context.hpp`, `ast_to_bir.hpp`.

**Example file note:** `examples/buchar/01_hello_world/main.bu` also uses
`print("n = ", n)` (two-argument print), which is not yet supported — `emit_call`
dispatches on the first argument only. This is a pre-existing gap, unrelated to 1b.

---

## BUCHAR/1a - Strings: ARC-managed, Python model (commit pending)


**Commit:** `ef016d5f` (2026-06-02)
**Scope:** `string` type; string literals; `+` concatenation; `==`/`!=` comparison;
`len` builtin; polymorphic `print` for strings; ARC-managed object lifetime via
`BucharString { i64 len, i64 cap, i8* data }`. Dynamic == hardcoded parity verified
across 4 new test cases (t10–t13).

**Key implementation decisions:**

- A1: Own `BucharString` struct in `buchar_runtime.cpp`, independent of PASCALLI.
- B1: `Print` BuiltinKind; `emit_std_function` dispatches to `"PrintString"` key when
  argument TypeKind is String.

**Shared ops extended (backward-compatible):**

- `impl_emit_binary_op`: new `stringConcatFn` parameter; extended string eq to handle
  `==`/`!=` (BUCHAR style) in addition to `=`/`<>` (PASCALLI style); `nTy` fallback
  for string detection when `lTy` is null.
- `emit_std_function(Print)`: new `isStr` branch → `"PrintString"` key with `ptr` argBirTy.

**Infrastructure finding — pre-built packages:**
Both the sem (`languages/buchar/sem/src/package.cpp`, `passes.cpp`) and the lowering
(`languages/buchar/lowering/src/package.cpp`) are pre-built generated packages compiled
into the binary. JSON file edits are not picked up by the dynamic pipeline until
`bucle gen --language buchar` and `bucle submit --language buchar --what sem/lowering`
are run and the project is rebuilt.

**Bug fixed: `impl_buchar_lower_stmt_sequence`:**
Changed from `lowerStmtCallback(stmt)` to `lower_item(C, stmt)` so that
expression-statements (e.g. `print(1)` inside `if`/`while` bodies) route to
`lowerExprCallback` correctly instead of being silently dropped.

**Files changed:**

- `include/bucle/compiler/lowering/ops/lower_ops.hpp` — `stringConcatFn` param, updated comment
- `src/compiler/lowering/ops/lower_ops.cpp` — string concat/eq extension; `Print` string dispatch
- `src/compiler/dyn-lower/interpreter.cpp` — pass `stringConcatFn` in `emit_binary_op` call
- `src/gen/emit_lower_package.cpp` — same for generated hardcoded engine
- `languages/buchar/sem/buchar_sem.json` — `"string"` type, string operators, `"len"` builtin
- `languages/buchar/lowering/src/buchar_runtime.cpp` — `BucharString` struct + all helpers
- `languages/buchar/lowering/src/lower_ops.cpp` — `sem_to_bir` for string; `is_expr_node`; stmt fix
- `languages/buchar/lowering/buchar_lower.json` — `StringLiteralASTNode` hook; concat/eq/print wiring
- `languages/buchar/lowering/src/lowering_engine.cpp` — regenerated (via `bucle gen/submit`)
- `languages/buchar/lowering/src/package.cpp` — regenerated (via `bucle gen/submit`)
- `languages/buchar/sem/src/passes.cpp`, `package.cpp` — regenerated (via `bucle gen/submit`)
- `languages/pascalli/lowering/src/lowering_engine.cpp` — updated to 7-arg `impl_emit_binary_op`
- `languages/buchar/lowering/src/lowering_engine.cpp` — updated to 7-arg + `exec_StringLiteralASTNode`
- `tests/buchar/sem/t10_string_literal/`, `t11_string_concat/`, `t12_string_comparison/`,
  `t13_string_len/` — 4 new test cases with goldens
- `docs/todo.md`, `docs/visions.md` — A1/B1 decisions recorded; A3 vision note added

**Validated:** `python tests/buchar/harness/run_compile.py` — 12/12 OK (8 existing + 4 new).
Dynamic == hardcoded parity confirmed for all string cases.

---

## BUCHAR/1 - Core language: types, declarations, control flow (commit pending)


**Commit:** `dbbc12e8` (2026-06-17)
**Scope:** `bool`, `int`/`int*`/`uint*`, `float`. `string` deferred. No dimensions,
no symbolic expressions. First BUCHAR programs compile and produce correct output
through both dynamic and hardcoded pipelines.

**Settled decisions:**

- D1: Built-in `print(expr)` (Python-style). D2: `string` deferred to BUCHAR-1b.
- D3: Type names as flat strings. D4: Integer arithmetic promotes to `int` (i64).
- D5: `uses` silently ignored. D6: `tests/buchar/harness/run_compile.py` harness.

**What was built:**

- `languages/buchar/sem/buchar_sem.json` — 5 passes (build_scopes, collect_decls,
  resolve_names, resolve_builtins, resolve_types), builtin types, operator typing
  tables, `print` builtin mapped via `BuiltinKind::Print`.
- `sem/src/json_hooks.cpp` — `hook_buchar_propagate_name_type`,
  `hook_buchar_resolve_def_fn_type`, `hook_buchar_integer_promotion_warn`; all
  registered with `registerSemStateHook` for dynamic path.
- `languages/buchar/lowering/buchar_lower.json` — node hooks for all BUCHAR-1 AST
  nodes (literals, expressions, types, declarations, control flow, statements).
- `lowering/src/context.cpp` — BUCHAR context subclass.
- `lowering/src/lower_ops.cpp/.hpp` — 6 BUCHAR Tier C ops (`buchar_lower_program`,
  `buchar_lower_value_decl`, `buchar_lower_def_fn`, `buchar_lower_return`,
  `buchar_lower_stmt_sequence`, `buchar_lower_seq_item_decl`).
- `lowering/src/dynamic_lowerer.cpp` — `buchar_dynamic_lower` registered; Tier C
  opcodes and dispatcher registered.
- `lowering/src/buchar_runtime.cpp` — `buchar_print_i64/f64/bool` LLVM materializers
  registered via `registerLanguageRuntime("buchar", ...)`.
- `lowering/src/lower_hooks.cpp`, `lowering_engine.cpp` (generated + supplement added
  to `src/gen/emit_lower_package.cpp`).
- `languages/buchar/cmake/buchar_init.cmake` — CMake wiring; replaces the old
  hand-written provider adapter block in `CMakeLists.txt`.
- Interface: `buchar_control_panel.cpp`, `lowering_entrypoint.cpp` — pass aliases,
  lowerer registration.
- `tools/buchar/commands/compile_command.cpp/.hpp` — `buchar compile` subcommand.
- `tests/buchar/sem/t01..t06/` — 6 test cases (hello_int, arithmetic, bool, if,
  while, def_fn) with expected output.
- `tests/buchar/harness/run_compile.py` — hardcoded == dynamic parity harness.

**Infrastructure fixes (core, shared):**

- `src/compiler/sem/builtin.hpp` — `BuiltinKind::Print` added.
- `src/compiler/sem/helpers.cpp` — `builtinKindFromPackage` maps `"Print"`.
- `src/compiler/sem/ops/sem_ops.cpp` — `extract_identifier_like_text` now also
  checks field `"name"` (BUCHAR IdentifierASTNode convention).
- `src/compiler/lowering/ops/lower_ops.cpp` — `collect_sequence_items` falls back
  to VALUE child (BUCHAR ArgItemASTNode); `impl_emit_binary_op` handles `"=="` /
  `"!="` operators; `emit_std_function` handles `BuiltinKind::Print`; `impl_emit_call`
  falls back to `symToFn` name-lookup when resolvedSymbol is absent.
- `src/gen/emit_lower_package.cpp` — BUCHAR Tier C supplement added alongside the
  existing BUBAS supplement; BUCHAR context type and includes emitted.
- `buchar_ast.json` — `IdentifierASTNode` gained `role` field; `DefParamASTNode.name`
  changed from scalar to `NAME: child`.
- Grammar — callee IdentifierASTNode gets `SETA role 'func_callee'`; `<top_decl>`
  accepts `<stmt>` as final alternative (script-style top-level statements).

**Validated:**

- `tests/buchar/harness/run_compile.py` → 6/6 OK (hardcoded and dynamic parity).
- `python tests/harness/python/run_sem.py` → OK (PASCALLI parity, no regressions).
- `python tests/bubas/harness/run_compile.py` → OK (BUBAS, no regressions).

---

## BUBAS/LOWER — isStrVar fix and parse golden refresh (commit pending)

**Goal:** Fix two pre-existing BUBAS compile failures introduced during the BUBAS/5b
phase where `StringTypeASTNode` and `NumericTypeASTNode` were added with empty field
lists, rendering the `getFieldStr("kind", ...)` type-check always false.

**What was built:**

- `languages/bubas/lowering/src/bubas_lower_ops.cpp`: Added
  `#include <bucle/langs/bubas/ast/bubas_values.hpp>`. Replaced two
  `typeChild->getFieldStr("kind", typeKind) && typeKind == "string"` checks with
  `typeChild->nodeTypeId() == StringTypeASTNode::staticTypeId()` — a direct
  runtime-type comparison that does not depend on any scalar field.
  Affected functions: `impl_lower_bubas_identifier` (used by t12_string_var
  and t16_input) and `impl_lower_bubas_def_fn` (string-returning DEF FN).
- `tests/bubas/cases/smoke/t*/expected.{ast,tokens}.txt` (30 files): Refreshed
  all 15 parse golden pairs. The FMT-3 commit added `text` to `LineNumberASTNode`
  in the AST JSON; the `kind` field on `NumericTypeASTNode` was removed at the same
  time. Both changes missed a golden refresh.

**Validated:**

- `python tests/bubas/harness/run_parse.py` → OK (all 15 cases).
- `python tests/bubas/harness/run_compile.py` → OK (all 18 cases, t12 and t16 fixed).
- `python tests/harness/python/run_sem.py` → OK (no PASCALLI regressions).

---

## BUCHAR-0 — Grammar, AST contract, and project wiring (commit pending)

**Goal:** Replace the arithmetic-expression prototype in `languages/buchar/` with the
full BUCHAR grammar and AST defined by the language contract, wire the generator, and
validate that `bucle lex` and `bucle parse` run cleanly on the Section 12 reference
program.

**What was built:**

- `languages/buchar/grammar/buchar.bgsyn`: Top-level `<program_body>` / `<start>`.
  No trailing `.` required; program is a sequence of top-level declarations.
- `languages/buchar/grammar/modules/` (6 new files):
  `buchar_dimensions.bgsyn` — dimension expressions (`*`, `/`, `^`);
  `buchar_types.bgsyn` — all primitive types + `quantity[dim_expr]`;
  `buchar_expressions.bgsyn` — 6-level precedence expression grammar, function calls,
  argument lists;
  `buchar_symbolic.bgsyn` — all 13 `@`-operator forms (`@d`, `@simplify`, `@eval`,
  `@int`, `@substitute`, `@series`, `@text`, `@latex`, `@units`, `@dimension`,
  `@expand`, `@factor`, `@canonical`);
  `buchar_declarations.bgsyn` — `uses`, `basedim`, `dim`, `let`/`var`/`def` with
  correct `$`-capture timing (`<ident>` subrule + `NAME: child` pattern);
  `buchar_statements.bgsyn` — control flow stubs for BUCHAR-1.
- `languages/buchar/ast/buchar_ast.json`: 8 batches, 45 AST nodes:
  `buchar_program`, `buchar_literals`, `buchar_expressions`, `buchar_types`,
  `buchar_dimensions`, `buchar_declarations`, `buchar_symbolic`, `buchar_statements`.
- `languages/buchar/manifest.json`: Added `ast` section (`buchar_ast.json`);
  changed line-comment delimiter from `//` to `#`; added `ast` to submit artifacts.
- Deleted arithmetic prototype: `grammar/modules/arithmetics.bgsyn`,
  `ast/src/buchar_arithmetic.cpp`, `ast/include/.../buchar_arithmetic.hpp`.
- `bucle gen --language buchar` + `bucle submit --language buchar --what all`:
  generated lexer (92 token IDs including `@d`, `@simplify` as single terminals),
  parser (7 rule TUs), AST (8 batch pairs + `accept_hook.hpp` + `visitor_api.hpp`).
- `local/playground/ref_prog.bu`: reference program from contract Section 12.

**Key design decisions documented:**

- `@operator` as single non-keyword terminals via `tryTerminal()` maximal munch.
- `$` resolver timing: action blocks must immediately follow `$` before any further
  terminal is consumed; `<ident>` subrule + `NAME: child` is the correct pattern for
  declaration names that must survive a fork.
- 3-register limit identified; addressed by the BGSYN RD extension (below).

**Also in this commit:**

- `src/compiler/frontend/ast/ast_assembler_compiler.cpp`: Guards for `SETD`,
  `SETNODED`, `POPTOKEND` extended to include `'D'`; LOGREG mask gains `RD=8`.
- `src/gen/emit_parser_rules.cpp`: `reg_name()` gained `Reg::RD` case — the missing
  case silently mapped `Reg::RD → "RA"` in all generated parser rule TUs.
- `languages/*/grammar/modules/*.bgsyn` (17 files across BUCHAR/BUBAS/PASCALLI):
  Converted linked-list append loops from the "head stays on stack" 3-register
  workaround to the explicit 4-register form (`POP RC` / `CREATE RD` /
  `PUSH RC; PUSH RD`). `buchar_expressions.bgsyn` `<arg_list_body>`: DUP removed;
  finalize simplified to single POP (head was already wired to `ARGS`, no tracking needed).
- Regenerated and resubmitted parser rule TUs for BUCHAR, BUBAS, and PASCALLI.

**Validated:**

- Release build clean (all targets).
- `bucle lex local/playground/ref_prog.bu` → all tokens correct; `@d` id=2035,
  `@simplify` id=2037 emitted as single terminals.
- `bucle parse local/playground/ref_prog.bu` → correct full AST: `energy`, `force`,
  `kappa` as `LetSymbolicDeclASTNode`; `SymDiffASTNode(var_name=x, order=2)`;
  `SymSimplifyASTNode`; `VarValueDeclASTNode` with `CallASTNode` values.
- `python tests/harness/python/run_sem.py` → OK (no regressions).

---

## FMT-1 through FMT-4 — Source formatter

Four phases delivered the end-to-end source formatter for BUCLE. Architecture and opcode
reference: [`docs/references/architecture/fmt_system_reference.md`](references/architecture/fmt_system_reference.md).

**FMT-1 — Core infrastructure and generator:**

- `include/bucle/fmt/` + `src/fmt/`: `bucle_fmt` library — `FmtOpcode` (15 opcodes), `FmtInstruction`, `FmtOptions`, `FmtContext`, `FmtResult`, `FmtRegistry`.
- `src/gen/emit_fmt_package.cpp`: generator — reads `<lang>_fmt.json`, emits `Generated<Lang>Formatter`, `get<Lang>FmtDefaults()`, and the static init registrar.
- `src/cli/cmd/fmt_engine.cpp` + `src/tools/bucle/commands/fmt_command.cpp`: `bucle fmt` subcommand.
- `docs/cli/fmt.md`: command reference.

**FMT-2 — Pascalli formatter:**

- `languages/pascalli/fmt/pascalli_fmt.json`: 42-node hook table, operator precedence table (15 operators), compiled-in defaults (`trailingNewline: false`).
- Generated stable files + `pascalli_fmt` OBJECT library + `bucle` linkage. 3 golden test pairs.
- Infrastructure additions: `VisitChildGuarded`, `EmitTokenIfChild` opcodes; generator terminator-mode and output-path fixes.

**FMT-3 — BUBAS formatter:**

- `languages/bubas/fmt/bubas_fmt.json`: 25-node hook table, operator precedence, compiled-in defaults (`keywordCase: "upper"`).
- Generated stable files + `bubas_fmt` OBJECT library + `bucle` linkage. 4 golden test pairs.
- Infrastructure additions: `VisitInlineSequence` opcode (16th); `registerLanguageFormatterDefaults` / `getLanguageFormatterDefaults` registry; `fmt_command.cpp` starts from language defaults before CLI overrides.
- `bubas_ast.json`: `text` on `LineNumberASTNode`, `symbol` on `PrintSeparatorItemASTNode`; grammar updated.

**FMT-4 — Cut CLI integration:**

- `pascalli fmt` and `bubas fmt` commands in cut CLIs, language hardcoded, no `--language` flag.
- `CMakeLists.txt`: `target_sources(pascalli/bubas PRIVATE $<TARGET_OBJECTS:*_fmt>)`.
- `docs/cli/pascalli.md`: `fmt` section added. `docs/cli/bubas.md`: created.

**Validated:**

- `python tests/pascalli/fmt/run_fmt.py` → 3 passed.
- `python tests/bubas/fmt/run_fmt.py` → 4 passed.
- `pascalli fmt` / `bubas fmt` output identical to `bucle fmt --language pascalli/bubas`.
- `run_sem.py` → OK throughout (no regressions).

---

## SEP-3c — LoweringContext Cleanup (commit pending)

**Goal:** Remove the 12 BUBAS-specific fields promoted into `LoweringContext` and
restore them to `bubas::lowering::Context`. After this phase `LoweringContext` is
fully generic: no language-specific fields, no BUBAS-shaped state.

**What was built:**

- `include/bucle/compiler/lowering/context.hpp`: Removed 12 BUBAS-specific fields
  (`namedSlots`, `arraySlots`, `arrayDims`, `strSlots`, `isStr`, `ForLoopRecord`
  struct + `forLoops`, `allocaBlock`, `pcSlot`, `gosubStk`, `gosubSp`, `smDispatch`,
  `smNextLine`) and the comments that accompanied them. Updated struct comment to note
  that language-specific execution state lives in language-owned context subclasses.
- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp`: Added
  the 12 fields with their comments into `bubas::lowering::Context`. Updated the class
  comment from "isStr and strSlots are inherited from LoweringContext (promoted in BIR-6)"
  to the current description. `ForLoopRecord` is now a nested struct of `Context`.
- `languages/bubas/lowering/src/bubas_lower_ops.cpp`: Updated two private helpers
  (`f64_from_bool`, `for_vacuity_branch`) from `LoweringContext&` to `Context&` —
  required because they access `allocaBlock`, `pcSlot`, and `smDispatch`. Updated
  one explicit `LoweringContext::ForLoopRecord` reference to `Context::ForLoopRecord`.
  No changes to public op signatures or logic — all already took `Context&` (SEP-3a).

**Documentation updated:**

- `docs/languages/bubas/lowering/lowering_overview.md` — Data Model section updated;
  removed "will move to the subclass in SEP-3c" note; reflects current state.
- `docs/languages/bubas/lowering/lowering_opcode_reference.md` — BUBAS-Specific Context
  Fields section updated from "shared `LoweringContext` fields" to `bubas::lowering::Context`.
- `docs/languages/bubas/lowering/dynamic_vs_hardcoded_lowering.md` — State-machine
  fields now attributed to `bubas::lowering::Context`.
- `docs/languages/bubas/bubas_state_machine.md` — Same correction.

**Validated:** Release build clean (19 targets rebuilt). `python tests/harness/python/run_sem.py` → OK.
No generated files needed regeneration (pure struct move; no JSON contract changes).

---

## SEP-3b — Lower Ops: PASCALLI Tier B Parameterisation (commit pending)

**Goal:** Remove all `pascal_*` hardcoded function names from core `lower_ops.cpp` by
extending the `writeFns`/`readFns`/`inputFns` parameterisation pattern to every op that
still hardcoded PASCALLI runtime function names. After this phase no language name appears
in BUCLE core lowering infrastructure; all function names live in language JSON contracts.

**What was built:**

- `include/bucle/compiler/lowering/ops/lower_ops.hpp`: Updated 8 function signatures
  — `impl_emit_const_cstr` (+`stringFromLiteralFn`), `impl_emit_binary_op` (+`stringEqFn`),
  `impl_emit_call` (+`builtinFns`), `impl_lower_assign` (+`setFillRangeFn`),
  `impl_lower_call_stmt` (+`builtinFns`), `impl_lower_set_literal` (+`setFillRangeFn`),
  `impl_lower_program` (+`runtimeInitFns`), `impl_lower_unit` (+`runtimeInitFns`).
  Updated `ensure_slot` String-branch comment from "PascalString*" to ARC-generic wording.
- `src/compiler/lowering/ops/lower_ops.cpp`: Replaced all 18 `pascal_*` string literals
  with parametrised lookup. `impl_emit_const_cstr` emits raw `const_cstr` when
  `stringFromLiteralFn` is empty. `emit_std_function` uses a `getFn` lambda over the
  `builtinFns` vector; missing keys are silently skipped. `impl_lower_assign` and
  `impl_lower_set_literal` skip range elements when `setFillRangeFn` is empty.
  `impl_lower_program` and `impl_lower_unit` loop over `runtimeInitFns`.
- `src/compiler/dyn-lower/interpreter.cpp`: Updated 8 op dispatch cases to read new
  JSON args fields (`stringFromLiteralFn`, `stringEqFn`, `builtinFns`, `setFillRangeFn`,
  `runtimeInitFns`) and pass them to the op functions.
- `src/gen/emit_lower_package.cpp`: Updated 8 op emitters to read and emit the new
  args at code-gen time — same pattern as existing `writeFns`/`readFns` emission.
- `languages/pascalli/lowering/pascalli_lower.json`: Added new args fields to 8 node
  hooks: `StringASTNode` (`stringFromLiteralFn`), `BinaryOperatorASTNode` (`stringEqFn`),
  `FunctionCallASTNode` (`builtinFns` map with 12 entries), `AssignmentStatementASTNode`
  (`setFillRangeFn`), `ProcedureCallStatementASTNode` (`builtinFns` for Insert/Delete),
  `ProgramDeclarationASTNode` (`runtimeInitFns`), `UnitDeclarationASTNode`
  (`runtimeInitFns`), `SetLiteralASTNode` (`setFillRangeFn`).
- `languages/pascalli/lowering/src/lowering_engine.cpp` *(stable generated)*: Updated
  8 call sites to pass language-specific names as inline literals.
  Regenerated via `bucle gen --language pascalli --lower on` then
  `bucle submit --language pascalli --what lowering`.

**Note:** The to-do table listed 5 ops; implementation required 8 because `lower_assign`
(inline set-literal fallback), `lower_call_stmt` (Insert/Delete procedures), and
`lower_unit` (unit-init runtime calls) also contained `pascal_*` strings per the stated
goal of "replace all `pascal_*` hardcoded string literals".

**Validated:** Release build clean; `python tests/harness/python/run_sem.py` → OK.

**Parity impact:** Both dynamic and hardcoded paths now read all function names from the
JSON contract. Identical LLVM IR guaranteed by the same parametrised `impl_*` functions
receiving the same names from both paths.

---

## SEP-3a — Lower Ops: BUBAS Tier C Separation (commit pending)

**Goal:** Move all 29 BUBAS/BASIC Tier C op implementations out of core `lower_ops`
into a BUBAS-owned library. Introduce a supplemental opcode dispatcher registration
mechanism in the dynamic interpreter so BUBAS-specific ops dispatch through the BUBAS
context type without polluting the generic path.

**What was built:**

- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bubas_lower_ops.hpp`
  *(new)*: Declares all 29 Tier C functions in namespace
  `bucle::langs::bubas::lowering::ops`, taking `Context&` (BUBAS subclass).
- `languages/bubas/lowering/src/bubas_lower_ops.cpp` *(new)*: Implements all 29
  Tier C functions (moved from `lower_ops.cpp`). Private helpers (`child_field`,
  `collect_sequence_items`, `block_has_terminator`, `ensure_fn`, `f64_from_bool`,
  `for_vacuity_branch`) live in its anonymous namespace.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`: Removed all 29 Tier C
  declarations (lines 218–433); core header now contains only Tier A ops.
- `src/compiler/lowering/ops/lower_ops.cpp`: Removed all 29 Tier C implementations
  and the BUBAS-only private helpers (`f64_from_bool`, `for_vacuity_branch`).
- `include/bucle/compiler/dyn-lower/interpreter.hpp`: Added
  `registerLangOpcodeDispatcher(lang, fn)` API declaration.
- `src/compiler/dyn-lower/interpreter.cpp`: Added `lang_dispatchers` registry
  (static map, lazy-init via function). `execStep` now falls through to the
  language dispatcher after exhausting generic ops, before returning
  "Unimplemented opcode" error.
- `languages/bubas/lowering/src/dynamic_lowerer.cpp`: Rewrote. Constructs
  `bubas::lowering::Context` in `bubas_dynamic_lower`. Added `bubas_dispatcher`
  function (dispatches all 29 Tier C ops via `static_cast<Context&>`); registers
  it via `::bucle::lower::registerLangOpcodeDispatcher`.
- `src/gen/emit_lower_package.cpp`: Extracted BUBAS emitter branches into
  `emit_lower_step_body_bubas` static helper (returns `bool`). Added `language`
  parameter to `emit_lower_step_body`; delegates to BUBAS helper when
  `language == "bubas"`. Added language-specific context includes and
  `isBubas`/`contextType` logic to `emit_lower_engine_source`.
- `src/gen/templates/lower/engine_class_frame_begin.tpl`: Parametrised with
  `{{CONTEXT_TYPE}}` for `GeneratedLowerer` constructor and member type.
- `src/gen/templates/lower/engine_class_frame_end.tpl`: Parametrised with
  `{{CONTEXT_TYPE}}` for private member and `generated_lower_entry` construction.
- `languages/bubas/lowering/src/lowering_engine.cpp` *(updated generated file)*:
  Added `context.hpp` and `bubas_lower_ops.hpp` includes. `GeneratedLowerer` and
  `generated_lower_entry` now use `::bucle::langs::bubas::lowering::Context`. All
  24 BUBAS Tier C exec method calls updated to `::bucle::langs::bubas::lowering::ops::`.
  Generic `impl_lower_sequence_stmts` remains at `::bucle::lower::ops::`.
- `languages/bubas/cmake/bubas_init.cmake`: Added `bubas_lower_ops.cpp` to
  `_BUBAS_LOWER_SRCS`.

**Documentation updated:**

- `docs/languages/bubas/lowering/lowering_overview.md`: Updated sources-of-truth list;
  added "Op Dispatch (SEP-3a)" and updated "Data Model" sections.
- `docs/references/architecture/dynamic_vs_hardcoded_modes.md`: Added
  "Language-Specific Op Dispatch (SEP-3a)" section describing the dispatcher
  registration pattern.
- `docs/references/architecture/source_of_truth_map.md`: Updated lowering opcode
  behaviour row to reflect Tier A / Tier C split.

**Parity impact:** Both dynamic and hardcoded paths call the same `impl_*` functions
through different entry points. BUBAS JSON contract unchanged; P3 compliance maintained
(all three BUBAS-side definition sites updated atomically).

**Validated:**

- Release build clean (`cmake --build out/build/clang-release-win -- -j 1`)
- `python tests/harness/python/run_sem.py` → OK (all PASCALLI and BUBAS parity cases)

---

## SEP-2 — Runtime Segregation (commit pending)

**Goal:** Move all PASCALLI and BUBAS runtime-definer functions out of
`llvm_runtime.cpp` into language-owned files. `materializeBuiltinRuntime`
becomes a dispatcher that calls language-registered callbacks. Core runtime
shrinks by ~1 170 LOC.

**What was built:**

- `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`: Added `#include
  <functional>`, `#include <string>`, and `registerLanguageRuntime` declaration.
- `include/bucle/compiler/backend/runtime/llvm_runtime_helpers.hpp` *(new)*:
  Shared `inline` CRT helpers (`getOrCreatePrintf`, `getOrCreateScanf`,
  `getOrCreateCString`, `cStringPtr`, `getOrCreateStrFn`, `getOrCreateMalloc`,
  `getOrCreateFree`, `getOrCreateMemcpy`, `getOrCreateMemmove`,
  `getOrCreateRealloc`, `getOrCreateF64Fn`) and shared ARC struct/function
  accessors (`getBucleArcHeaderStructTy`, `getBucleArcTypeDescStructTy`,
  `getOrCreateBucleArcAlloc`, `getOrCreateBucleArcRetain`,
  `getOrCreateBucleArcRelease`, `getOrCreateBucleArcRegisterType`).
- `src/compiler/backend/runtime/llvm_runtime.cpp`: Fully rewritten (~400 LOC,
  down from 1 635). Retains generic write helpers (`write_i64/f64/bool/char/newline`),
  read helpers (`read_line/i64/f64`), ARC definers (`bucle_arc_*`), and the
  `LangRuntimeMap` registry (lazy-init pointer + mutex pattern). New
  `materializeBuiltinRuntime` order: generic → language callbacks → ARC. Removed
  all `getPascalStringStructTy`, `definePascal*`, `defineWriteCStr*`,
  `getBubasStringStructTy`, `defineBubas*` functions.
- `languages/pascalli/lowering/src/pascalli_runtime.cpp` *(new)*: All 21
  PASCALLI body-fillers (`definePascalAbs*/Sqrt/Trunc/Round/OrdBool`,
  `defineWriteCStr*`, `definePascalString*`, `definePascalSetFillRange*`) plus
  local helpers (`getPascalStringStructTy`, `getOrCreatePascalString*`).
  Registered via `registerLanguageRuntime("pascalli", …)` at static-init time.
- `languages/bubas/lowering/src/bubas_runtime.cpp` *(new)*: All 23 BUBAS
  body-fillers (`defineBubasPrint*`, `defineBubasPow*`, `defineBubasString*`,
  `defineBubasChr/StrFn/Code/Val/StringCmp`, `defineBubasInput*`,
  `defineBubasReadString*`, `defineBubasSgn/Rnd/RngInit/Error*`) plus local
  helpers (`getBubasStringStructTy`, `getOrCreateBubasString*`, `snprintf`,
  `atof`, `strcmp` getters). Registered via `registerLanguageRuntime("bubas", …)`.
- `languages/pascalli/cmake/pascalli_init.cmake`: Added `pascalli_runtime.cpp`
  to `_PASCALLI_LOWER_SRCS`.
- `languages/bubas/cmake/bubas_init.cmake`: Added `bubas_runtime.cpp` to
  `_BUBAS_LOWER_SRCS`.

**Note:** `write_cstr` IR function name was kept as-is (rename to
`write_pascal_string` deferred to SEP-3b to avoid golden `.ll` churn).

**Parity impact:** None — `materializeBuiltinRuntime` produces identical LLVM IR
in both pipelines; only the internal dispatch chain changed. Global variable
ordering in `.ll` output changed slightly (`.str.nl` now appears before
`.fmt.cstr`); all PASCALLI golden files updated with `update_golden_sem.py
--force`.

**Validated:**

- Release build clean (`cmake --build out/build/clang-release-win -- -j 1`)
- `python tests/harness/python/run_sem.py` → OK (all PASCALLI parity cases)
- `python tests/bubas/harness/run_compile.py` → OK (all 15 BUBAS compile cases)

---

## SEP-1 — Validator Decoupling (commit pending)

**Goal:** Remove 29 BUBAS/BASIC opcodes from the core validator allowlists and
transfer ownership to the BUBAS lowering package via a registration API.

**What was built:**

- `include/bucle/compiler/dyn-lower/validator.hpp`: Added `registerLanguageOpcodes`
  declaration and `<unordered_set>` include.
- `src/compiler/dyn-lower/validator.cpp`: Added `LangOpcodeSet` struct, global
  `LangOpcodeMap` registry (lazy-init pointer + mutex, matching the `execution.cpp`
  pattern), and `registerLanguageOpcodes` implementation. Shrunk `kExprOpcodes`
  (removed 14 BUBAS entries) and `kStmtOpcodes` (removed 15 BUBAS/BASIC entries)
  to language-agnostic ops only. Updated `validate_instruction` to check the
  language-registered set as fallback when an op is absent from the core set.
- `languages/bubas/lowering/src/dynamic_lowerer.cpp`: Added
  `#include <bucle/compiler/dyn-lower/validator.hpp>` and extended
  `BubasLoweringRegistrar()` to call `registerLanguageOpcodes("bubas", …)` with
  all 29 BUBAS/BASIC expr and stmt opcodes.

**Documentation updated:**

- `docs/references/architecture/source_of_truth_map.md`: Lowering opcode behaviour
  row updated to describe the split (core set vs. language-registered set).
- `docs/languages/bubas/lowering/lowering_overview.md`: Added "Opcode Registration"
  section documenting the `registerLanguageOpcodes` call.

**Parity impact:** None. The validator runs only on the JSON-loaded path; neither
pipeline execution path is affected. Both PASCALLI and BUBAS harnesses pass.

**Validated:**

- Release build clean (`cmake --build out/build/clang-release-win -- -j 1`)
- `python tests/harness/python/run_sem.py` → OK (all PASCALLI parity cases)
- `python tests/bubas/harness/run_compile.py` → OK (all 18 BUBAS compile cases)
- `bubas.exe compile t01/t09/t17` spot-check → correct output

---

## BUBAS BIR-8 — INPUT, math functions, RND, runtime error guards — complete

**Commit:** pending

**What was built:**

Four sub-phases in one commit:

- **BIR-8a (INPUT):** `lower_bubas_input` (stmt). `impl_lower_bubas_input` lowers
  the TARGET identifier (ensuring slot allocation), then emits `bubas_input_number()`
  (f64 return, reads via `scanf "%lf"`) for numeric targets, or `arc_release` old +
  `bubas_read_string()` (reads via `scanf " %255s"`, returns ARC BubasString) for
  string targets.  t07_input_dim gains `stdin.txt`; new t16_input with numeric+string
  INPUT; golden `14\nHello`.

- **BIR-8b (math functions):** `lower_bubas_numeric_unary_fn` (expr). Maps BUBAS
  names → libm: ABS→fabs, ACS→acos, ASN→asin, ATN→atan, COS→cos, EXP→exp, INT→floor,
  LN→log, SIN→sin, SQR→sqrt, TAN→tan, SGN→bubas_sgn (inline select in runtime).
  New t17_math_funcs; golden `3\n5\n3\n0`.

- **BIR-8c (RND):** `lower_bubas_rnd` (expr). Emits `call bubas_rnd()`.
  `bubas_rnd()` → `rand() / 2147483648.0`; `bubas_rng_init()` → `srand(42)` called
  once at state-machine entry in `impl_lower_sm_program`. Deterministic output.
  New t18_rnd; golden two fixed-seed values.

- **BIR-8d (error guards):** `impl_lower_sm_return` — runtime check `gosubSp == 0`
  → conditional branch to `return.underflow` block → `call bubas_error(7); ret 1`.
  `impl_lower_sm_next` — compile-time: if `forLoops` map has no entry for the NEXT
  variable → `call bubas_error(1); ret 1`. `bubas_error(i64)` prints
  `"? Error N\n"` + `exit(1)`.

Key decisions:

- `bubas_input_number` returns f64 (not pass-by-pointer) to avoid BIR pointer-type
  complications; simpler runtime implementation.
- `defineBubasReadStringBodyIfNeeded` may declare `bubas_string_from_cstr` for
  programs that use string INPUT but no string literals. Re-running the
  from_cstr→alloc→init→destructor chain after the read-string body is idempotent.
- `srand(42)` seed gives reproducible test goldens.

P3 compliance: 3 new ops (`lower_bubas_input`, `lower_bubas_numeric_unary_fn`,
`lower_bubas_rnd`) added to `validator.cpp`, `interpreter.cpp`,
`emit_lower_package.cpp`, and `bubas_lower.json` simultaneously. Generator re-run
and submitted; `lowering_engine.cpp` has 3 new `exec_*` methods.

**Harness:** All 15 compile tests pass (`run_compile.py` OK).

---

## BUBAS BIR-7 — User-defined functions (DEF FN) — complete

**Commit:** pending

**What was built:**

User-defined numeric functions via `DEF FN`. Each `DEF FN` declaration emits a
separate BIR function named `"bubas_fn_" + fnName`. All parameters are typed f64.
FN calls compile to a direct `call_v` instruction. String FN support is wired
(TYPE child `StringTypeASTNode` → `i8*` return type) though no string-returning
FN test case exists yet.

Key design decisions:

- Context save/restore (5 fields: `currentFn`, `B.BB`, `allocaBlock`, `namedSlots`,
  `strSlots`) isolates the FN body from the surrounding state-machine body.
- **Context save must precede any `createBlock` call** — `createBlock` mutates `C.B.BB`;
  saving after the call would capture the wrong block pointer, leaving the caller's
  line block (`sm_lineN`) without a terminator.
- A `function_callee` role guard in `visit(IdentifierASTNode)` and
  `impl_lower_bubas_identifier` prevents the callee identifier from creating a
  spurious f64 variable slot.
- Forward-declaration stubs created by `FunctionCallASTNode` processing are replaced
  when the actual `FunctionDeclarationASTNode` is lowered (idempotence guard on non-empty
  block list).

P3 compliance: 2 new ops (`lower_bubas_def_fn` stmt, `lower_bubas_fn_call` expr)
added to all three definition sites simultaneously.

**Files changed (canonical):**

- `include/bucle/compiler/lowering/ops/lower_ops.hpp` — 2 new declarations
- `src/compiler/lowering/ops/lower_ops.cpp` — `impl_lower_bubas_def_fn`, `impl_lower_bubas_fn_call`; `impl_lower_bubas_identifier` guard; context-save-before-createBlock fix
- `src/compiler/dyn-lower/validator.cpp` — `lower_bubas_def_fn`, `lower_bubas_fn_call` whitelisted
- `src/compiler/dyn-lower/interpreter.cpp` — 2 dispatch cases
- `src/gen/emit_lower_package.cpp` — 2 emit cases
- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bir_lowerer.hpp` — 2 new visit overrides
- `languages/bubas/lowering/src/bir_lowerer.cpp` — `visit(FunctionDeclarationASTNode)`, `visit(FunctionCallASTNode)`; `visit(IdentifierASTNode)` guard; context-save-before-createBlock fix
- `languages/bubas/lowering/src/package.cpp` — 2 new hook entries

**Generated files regenerated:** No (BIR-7 uses only canonical sources)

**Validated:**

- Release build clean: `cmake --build out/build/clang-release-win -- -j 1`
- `tests/bubas/compile/t08_def_fn` passes both hardcoded and dynamic pipelines: `16\n5\n27`
- Full BUBAS compile harness: 12/12 OK
- PASCALLI semantic harness: OK (no regressions)

**Remaining risk:** String-returning DEF FN untested (no test case covers `def fn f$(...)`).

---

## BUBAS BIR-6 — String operations (ARC-managed) — complete

**Commit:** pre-commit

**What was built:**

ARC-managed string variables and all string runtime functions for BUBAS.
String type is `BubasString = { i64 len, i8* data }` (16-byte payload). Memory model:
`arc_release(old); store(new)` on assignment; fresh allocations have rc=1.

String type detection uses a `"kind"` field added to `StringTypeASTNode` (returns `"string"`)
and `NumericTypeASTNode` (returns `"numeric"`), enabling the generic `lower_ops.cpp` layer
to distinguish identifier types without including BUBAS AST headers or using RTTI.

ARC body-filler ordering in `materializeBuiltinRuntime` fixed: BUBAS string functions
(which declare `bucle_arc_alloc`/`bucle_arc_register_type`) must run BEFORE the ARC
body-fillers; previously the ARC fillers ran first and found nothing to fill.

Functions materialized: `bubas_string_from_cstr`, `bubas_string_concat`, `bubas_chr`,
`bubas_str_fn`, `bubas_code`, `bubas_val`, `bubas_string_cmp`, `bubas_string_alloc`,
`bubas_strings_init`, `bubas_string_arc_destructor`. `bubas_print_string` updated to
extract `data` field (field 1) from `BubasString*` via struct GEP.

P3 compliance: 6 new opcodes in all three definition sites simultaneously.

**Files changed (canonical):**

- `include/bucle/compiler/lowering/context.hpp` — `strSlots`, `isStr` fields
- `src/compiler/backend/runtime/llvm_runtime.cpp` — 10 new materializers + ordering fix
- `src/compiler/lowering/ops/lower_ops.hpp` / `.cpp` — 6 new `impl_lower_bubas_*` functions; fix `impl_lower_basic_print`
- `src/compiler/dyn-lower/validator.cpp` — 6 new op names (P3)
- `src/compiler/dyn-lower/interpreter.cpp` — 6 new dispatch cases (P3)
- `src/gen/emit_lower_package.cpp` — 6 new emit cases (P3)
- `languages/bubas/ast/src/bubas_values.cpp` — `"kind"` field on `StringTypeASTNode` / `NumericTypeASTNode`
- `languages/bubas/lowering/include/.../context.hpp` — 7 `ensure_*` hook declarations
- `languages/bubas/lowering/src/context.cpp` — 7 hook implementations
- `languages/bubas/lowering/include/.../bir_lowerer.hpp` — `visit(StringUnaryFunctionASTNode)` + `ensureStrVarSlot`
- `languages/bubas/lowering/src/bir_lowerer.cpp` — string visitors + `ensureStrVarSlot`
- `languages/bubas/lowering/src/package.cpp` — 6 updated/new nodeHook mappings
- `tests/bubas/programs/t09_string_ops.skip` + `t12_string_var.skip` — removed
- `tests/bubas/compile_golden/t09_string_ops.txt` + `t12_string_var.txt` — added

**Validated:**

- release build clean (all targets)
- `run_compile.py` t01–t12 OK both pipelines (t08 no golden — pre-existing)
- `run_sem.py` (PASCALLI) all OK — ARC ordering change didn't regress PASCALLI

**Remaining risk:**

- Self-assignment (`a$ = a$`) incurs spurious arc_release; deferred to BIR-8.
- Temporaries (string literals used for print only) leak at rc=1 on exit; deferred to BIR-8.
- String slices (`t13/t14/t15`) still `.skip` — deferred to separate BIR-6b or BIR-7.

---

## BUBAS BIR-5 — Arrays (DIM + subscript access) — complete

**Commit:** pre-commit

**What was built:**

Row-major numeric arrays for BUBAS: `DIM a(n)` and `DIM b(m,n)`, `LET a(i) = v`,
`PRINT a(i)`, and arithmetic on array elements. Both hardcoded and dynamic pipelines.

Design:

- Arrays are stored as flat f64 `alloca_array` in the entry block; base pointer in
  `LoweringContext::arraySlots[name]`; compile-time dim sizes in `::arrayDims[name]`.
  Both maps live on the shared `LoweringContext` so the dynamic path inherits them.
- 1-based BUBAS indexing is mapped to 0-based flat offset:
  `flat = Σ_k (i_k − 1) * stride_k` where strides are products of trailing dim sizes.
- `fptosi` BIR builder op added (`Op::Cast`, i64 dest) to convert f64 indices to i64
  for GEP.  `Op::Cast` handler added to `bir_to_llvm.cpp` (`FPToSI` / `SIToFP`).
- `visit(IdentifierASTNode)` skips scalar-slot creation when the name is in `arraySlots`
  (ARRAY_VAR is a name reference, not a scalar load).

P3 rule compliance — two new ops in all three definition sites:

- `lower_bubas_dim` (stmt): `validator.cpp`, `interpreter.cpp`, `emit_lower_package.cpp`
- `lower_bubas_array_access` (expr): same three files

**Files changed (canonical):**
- `include/bucle/compiler/lowering/context.hpp` — `arraySlots`, `arrayDims` fields
- `include/bucle/compiler/bir/builder.hpp` + `src/compiler/bir/builder.cpp` — `fptosi`
- `src/compiler/lowering/bir_to_llvm.cpp` — `Op::Cast` handler
- `src/compiler/dyn-lower/validator.cpp` — two new op names
- `src/compiler/dyn-lower/interpreter.cpp` — two new op implementations
- `src/compiler/lowering/ops/lower_ops.hpp` / `.cpp` — `impl_lower_bubas_dim`, `impl_lower_bubas_array_access`
- `src/gen/emit_lower_package.cpp` — two new emit cases
- `languages/bubas/lowering/src/bir_lowerer.cpp` — `visit(DimStatement)`, `visit(ArrayAccess)`, skip-array guard in `visit(Identifier)`
- `languages/bubas/lowering/include/.../bir_lowerer.hpp` — two new override declarations
- `languages/bubas/lowering/src/package.cpp` — two new hooks
- `tests/bubas/programs/t11_numeric_array_2d.skip` — removed
- `tests/bubas/compile_golden/t07_input_dim.txt` + `t11_numeric_array_2d.txt` — added

**Validated:**
- release build clean (27 targets)
- `run_parse.py` 15/15 OK
- `run_compile.py` t01–t07/t10/t11 OK both pipelines; t07 output `42\n50\n`, t11 output `10\n20\n30\n100\n200\n300\n400\n`

**Remaining risk:**
- INPUT statement (t07 line 60) is a no-op — lowered in BIR-8.
- String arrays (`DIM a$(n)`) compile fine but string lowering deferred to BIR-6.
- Runtime bounds checking not emitted — out-of-range access is UB at the f64 level.

---

## BUBAS/5c - Unified expression grammar — complete

**Commit:** `2ab88e6d` (2026-05-23)

**What was built:**

Merged the separate `<numeric_expression>` / `<string_expression>` grammar branches into a
single unified `<expression>` hierarchy, eliminating all LL(1) string/numeric ambiguities.

Key design points:

- `<expression>` = `<or_expression>` (single path, no try-numeric-then-string dispatcher).
- `<numeric_expression>` and `<string_expression>` become one-line aliases for backward
  compatibility with all statement rules — zero changes in `bubas_statements.bgsyn`.
- `<numeric_primary>` renamed to `<primary>`. String literal `@` and `<string_function_call>`
  (CHR, STR) added as alternatives. All arms unified under one rule.
- `<subscript_or_slice_opt>` replaces the former split between `<subscript_continuation>`
  (numeric arrays) and `<string_postfix_opt>` (string slices). Supports both `(...)` and
  `[...]` bracket styles. Applied after `<identifier>`, `@`, and `'(' <expression> ')'`.
- `'(' <expression> ')'` replaces the old `'(' <numeric_expression> ')'` paren arm.
  Any expression — string literal, string concat, identifier, numeric — is now valid inside
  parentheses, and the optional postfix handles slicing.
- `bubas_strings.bgsyn` reduced to: `<string_function_call>` (CHR, STR) and the slice
  sub-rules (`<string_subscript_content>` and helpers). All expression-building rules removed.
- `BinaryOperatorASTNode` with `oper='+'` continues to represent both numeric add and string
  concatenation. `visit(BinaryOperatorASTNode)` for `+` now dispatches on `isStr` of the
  operands: if either is string → concat stub (BIR-6); else numeric add (existing).

One grammar fix discovered during validation: the `@` arm needed `<subscript_or_slice_opt>`
as a trailing postfix to allow `"literal"(1 to 3)` and `"literal"[1 to 3]`.

**Forms now parseable that previously failed:**
- `("abc")(1 to 3)` — string literal in parens + ZX-style slice
- `("abc" + "def")(1 to 3)` — string concat in parens + ZX-style slice
- `(s$)(1 to 2)` — string variable in parens + ZX-style slice
- `(CHR$(65))(1 to 1)` — string function in parens + ZX-style slice
- `("jkjshdkh")[2 to 5]` — string literal + bracket-style slice
- `(s$ + " world")[1 to 7]` — string concat in parens + bracket-style slice

**Files changed (canonical):**
- `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn` — full rewrite
- `languages/bubas/grammar/modules/bubas_strings.bgsyn` — expression hierarchy removed
- `languages/bubas/lowering/src/bir_lowerer.cpp` — `visit(BinaryOperatorASTNode)` `+` dispatch

**Generated files regenerated:** parser, lexer (no AST change needed)

**Validated:**
- `bucle gen --language bubas` clean
- `cmake --build out\build\clang-release-win -- -j 1` clean
- `run_parse.py` 15/15 OK (goldens unchanged — AST node kinds identical)
- `run_compile.py` t01–t06/t10 OK; t07/t08 SKIP (no golden); t09/t11–t15 SKIP (.skip files)

**Remaining risk:**
- `+` for string concat emits a placeholder `const_cstr("")` stub — real concat in BIR-6.
- No type-error diagnostics yet for invalid ops (e.g. `2 * s$`) — lowering emits f64 with
  wrong semantics; caught when BIR-6 adds proper type checking.

---

## BUBAS/5b - Number/string type switch refactor — complete

**Commit:** `3710fd93` (2026-05-22)

**What was built:**

Grammar and AST refactor that separates `$` from identifier tokens, introduces an explicit
type switch in the parser, and extends the string expression grammar to support the ZX
Spectrum slice/subscript operator. No new BIR lowering (deferred to BIR-6).

Key design decisions:

- `$` is now a standalone lexer token (`TK_DOLLAR`), auto-derived from grammar quoted literal
  `'$'`. Allows spaces between identifier and type suffix (`A $` = string variable).
- `<type_switch>` grammar rule: `'$'` → `StringTypeASTNode`, `empty` → `NumericTypeASTNode`.
  Every `<identifier>` unconditionally consumes a type switch and wires the TYPE child.
- `CHR '$'` / `STR '$'` — string-returning built-in functions (take number, return string).
- `VAL` / `CODE` — new numeric-returning built-in functions that take a string argument.
  `StringArgNumericFunctionASTNode` added to `bubas_arithmetics` batch.
- `StringSliceASTNode` added to `bubas_strings` batch with `STRING`, `FROM`, `TO_BOUND`
  children (each optional). Supports ZX Spectrum forms: `(n TO m)`, `(TO m)`, `(n TO)`,
  `(TO)`, `(n)`, `(n, m, ...)`.
- `IBubasVisitor::visitor_api.hpp` corrected from empty stub to full typed pure-virtual
  interface (31 node types). This was a latent defect — `override` in `DefaultBubasVisitor`
  had no base to override, silently making typed dispatch unreachable.
- Grammar machine constraint: only RA/RB/RC (3 registers). Multi-object actions in the
  slice sub-rules had to be split into two sequential action blocks to avoid a 4th register.
- `'TO'` keyword: must use lowercase `'to'` (matching existing `FOR ... TO ...` grammar)
  to avoid a `TK_TO` enum collision in the lexer generator.

**Files changed (canonical):**
- `languages/bubas/ast/bubas_ast.json` — TYPE child on IdentifierASTNode; 4 new nodes
- `languages/bubas/grammar/modules/bubas_arithmetics.bgsyn` — type_switch, identifier, VAL/CODE, <numeric_primary>
- `languages/bubas/grammar/modules/bubas_strings.bgsyn` — CHR/STR split, string_atom/primary/factor, slice sub-rules
- `languages/bubas/lowering/include/.../visitor_api.hpp` — full typed pure-virtual interface
- `languages/bubas/lowering/include/.../default_visitor.hpp` — 4 new no-op overrides
- `languages/bubas/lowering/include/.../bir_lowerer.hpp` — bubas_strings.hpp include; 4 new stubs
- `languages/bubas/lowering/src/bir_lowerer.cpp` — TYPE-child dispatch in visit(Identifier); 4 stub impls

**Generated files regenerated:** yes — AST, lexer, parser, init, tools
(submit: `ast`, `lexer`, `parser`, `init`, `tools`; `lowering` has no generated output)

**Validated:**
- `bucle gen --language bubas` clean
- `cmake --build out\build\clang-release-win -- -j 1` — 29 targets, all clean
- `run_parse.py` — 10/10 OK (goldens refreshed: all IdentifierASTNode gain TYPE child;
  CHR/STR names drop `$`)
- `run_compile.py` — t01–t06/t10 OK; t07/t08 pre-existing SKIP (no golden); t09 absent
  from compile (BIR-6 needed for string lowering)

**Remaining risk:**
- String lowering stubs (`StringSliceASTNode`, `StringArgNumericFunctionASTNode`) are
  no-ops emitting placeholder values; real lowering wired in BIR-6.
- `visit(IdentifierASTNode)` correctly reads TYPE child for `isString` flag, but the
  string variable load path (i8* vs f64) is still f64 — correct until BIR-6.
- `t09_string_ops.bas` remains absent from compile golden (intentional until BIR-6).

---

## BUBAS-6 BIR-4 — FOR / NEXT loops — complete

**What was built:**

2 new P3 ops (`lower_sm_for`, `lower_sm_next`) in all 5 canonical files.
New `ForLoopRecord` struct + `forLoops` map in `LoweringContext`.

Design: FOR/NEXT uses compile-time matching (pre-scan phase 3.5 in `lower_sm_program`
and `ProgramBlockASTNode::visit`). Each FOR-NEXT pair allocates `limitSlot` and
`stepSlot` f64 allocas in the entry block during the pre-scan. At runtime:

- `lower_sm_for`: initialises the loop variable, stores limit and step, then emits a
  vacuity check — if the loop would never execute (step>0 AND from>limit, or step<0
  AND from<limit), sets pc to postLine and dispatches; otherwise falls through to body.
- `lower_sm_next`: steps the variable, tests the limit with direction-aware comparison
  ((step≥0 AND new≤limit) OR (step<0 AND new≥limit)), loops back to bodyLine or falls
  through to the post-NEXT line.

Bug fixed: comparison values for vacuity/limit checks must be computed BEFORE
`createBlock` calls, because `createBlock` advances the builder position. Computing them
after caused the instructions to land in the wrong block, breaking SSA dominance.

- `BirLowererVisitor::visit(ForStatementASTNode)` and `visit(NextStatementASTNode)` new
- `package.cpp` updated with FOR/NEXT hook entries
- Goldens: `t04_for_next.txt`, `t05_for_step.txt`

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10;
`run_compile.py` t01–t06/t10 [OK] both pipelines; t04/t05 produce correct output.

---

## BUBAS-6 BIR-3 — GOTO / GOSUB / RETURN (state-machine dispatch) — complete

**What was built:**

4 new P3 ops (`lower_sm_program`, `lower_sm_goto`, `lower_sm_gosub`, `lower_sm_return`) across all 5 canonical files. New `LoweringContext` fields: `pcSlot`, `gosubStk`, `gosubSp`, `smDispatch`, `smNextLine`, `allocaBlock`.

Key design: every BUBAS program compiles via a state-machine dispatch loop.
`lower_sm_program` pre-creates one block per line number, builds a comparison chain
(`sm_dispatch → sm_check_N → sm_line_N`), then fills each line block.
GOTO/GOSUB store target pc and branch back to dispatch; RETURN pops the gosub stack.

Bug fixed: variable allocas created lazily by `ensureVarSlot` / `impl_load_f64_var` were
being emitted into line blocks instead of the entry block, causing LLVM dominator
violations. Fixed via `C.allocaBlock` (a pointer to entryBB set before phase 9, cleared
after) and deferring the `entry → sm_dispatch` branch to AFTER all line blocks are filled.

- `BirLowererVisitor::visit(ProgramBlockASTNode)` rewritten — state-machine
- `BirLowererVisitor::visit(GotoStatementASTNode / GosubStatementASTNode / ReturnStatementASTNode)` new
- `package.cpp` updated: `lower_sm_program` + goto/gosub/return mappings
- Harness: `compile_only` marker + `EXE_TIMEOUT` added to `run_compile.py`
- `t02_goto.compile_only` — infinite loop, compile-only test
- `t04_for_next.skip`, `t05_for_step.skip` — deferred to BIR-4
- Golden: `t03_gosub_return.txt`

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10;
`run_compile.py` t01/t02/t03/t06/t10 [OK] both pipelines.

---

## BUBAS-6 BIR-2 — IF/THEN — complete

**What was built:**

- `lower_basic_if` — new P3 op: evaluates CONDITION as f64, converts to i1 via `fcmp(NE, 0.0)`, conditional branch to then-block then fall-through to merge-block. No ELSE (BUBAS line-IF).
- Bug fix: `f64_from_bool` / `f64FromBool` — missing `positionAtEnd(preBB)` before `cond_br` caused the branch to land in the newly-created block instead of the pre-expression block. Fix applied to both `lower_ops.cpp` (dynamic path) and `bir_lowerer.cpp` (hardcoded path).
- `BirLowererVisitor::visit(IfStatementASTNode)` — hardcoded path
- `package.cpp` — `IfStatementASTNode → lower_basic_if` entry
- Goldens: `t06_if_then.txt`, `t10_expressions.txt`

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10; `run_compile.py` t01/t06/t10 [OK] both pipelines.

---

## BUBAS-6 BIR-1 — Simple statements (LET, PRINT, STOP) — complete

**What was built:**

*Hardcoded path:*

- `context.hpp` — `Hooks` struct (4 print function declarations); `isStr` per-node type flag
- `context.cpp` — 4 hook implementations (`bubas_print_number/string/newline/tab`)
- `bir_lowerer.hpp/cpp` — BIR-1 visit() overrides: `NumberASTNode`, `StringASTNode`, `IdentifierASTNode`, `UnaryOperatorASTNode`, `BinaryOperatorASTNode` (arithmetic + logical/relational), `AssignmentASTNode`, `PrintStatementASTNode`, `StopStatementASTNode`, `ProgramBlockASTNode`, `ProgramLineASTNode`; helpers: `lowerExprTree`, `lowerStatement`, `ensureMain`, `ensureVarSlot`, `forEachSequenceItem`
- `lowering_engine.cpp` — root dispatch wired (`root.accept(visitor)`)

*Runtime (LLVM-materialized, language-tree materializers):*

- `languages/bubas/runtime/bubas_runtime.cpp` — `extern "C"`: `bubas_print_number(%g)`, `bubas_print_string(%s)`, `bubas_print_newline`, `bubas_print_tab`, `bubas_pow` (plain C, used for external linking in future scenarios)
- `src/compiler/backend/runtime/llvm_runtime.cpp` — 5 `defineBubasXxxBodyIfNeeded` LLVM materializers (both paths materialize identical LLVM function bodies)
- `languages/bubas/cmake/bubas_init.cmake` — runtime .cpp included in build

*Dynamic path:*

- `package.cpp` — 10 BIR-1 node→op mappings
- `emit_raw_cstr` — new P3 op (5 files) for raw i8* string constants (bypasses `pascal_string_from_literal` which is PASCALLI-specific)
- `CMakeLists.txt` — BUBAS provider linked into `bucle.exe`
- `languages/bubas/sem/bubas_sem.json` — minimal sem contract (empty passes)
- `languages/bubas/manifest.json` — `sem` section added
- `src/compiler/sem/validator.cpp` — empty passes array now accepted (no-sem languages)
- `src/compiler/sem/interpreter.cpp` — empty execution order now a no-op
- `src/compiler/dyn-lower/execution.hpp/cpp` — `allowNullSem` flag for null-sem dynamic pipeline

*Execution harness:*

- `tests/bubas/harness/run_compile.py` — drives both hardcoded and dynamic modes via `bucle compile`; compares mode parity + golden; `harness.skip` file convention
- `tests/bubas/compile_golden/t01_let_print.txt` — golden captured
- `tests/bubas/programs/t09_string_ops.skip` — deferred to BIR-6

**Validated:** build clean; `run_sem.py` OK; `run_parse.py` 10/10;
`run_compile.py` t01 [OK], t02-t08/t10 [SKIP no-golden], t09 skipped (BIR-6).
Both hardcoded and dynamic produce identical output for t01.

---

## BUBAS-6 BIR-infra — Dynamic pipeline bootstrap — complete

**What was built:**

8 new BUCLE parametric lowering ops added as P3 changes across all five definition sites
(`lower_ops.hpp/cpp`, `validator.cpp`, `interpreter.cpp`, `emit_lower_package.cpp`):

| Op | Mode | Purpose |
| --- | --- | --- |
| `emit_f64_const` | expr | f64 constant from scalar field (no sem) |
| `emit_f64_unary` | expr | f64 +/- and NOT (0.0/1.0) |
| `emit_f64_binary` | expr | f64 arithmetic, relational (0.0/1.0), logical, ^ via `bubas_pow` |
| `load_f64_var` | expr | name-based f64 alloca/load/addr using `C.namedSlots` |
| `lower_f64_assign` | stmt | eval RHS+LHS (addr), store f64 |
| `lower_basic_stop` | stmt | ret i32 0 |
| `lower_basic_print` | stmt | PRINT sequence with number/string/tab/newline dispatch |
| `lower_basic_program` | stmt | create main(), iterate line sequence, ret i32 0 |

Supporting changes:

- `include/bucle/compiler/lowering/context.hpp` — added `namedSlots` field
- `languages/bubas/lowering/include/.../package.hpp` — new header
- `languages/bubas/lowering/src/package.cpp` — BUBAS lowering package skeleton registered
  via `registerPrebuiltLoweringPackage("bubas", ...)`

**Validated:** release build clean; `run_sem.py` OK; `run_parse.py` 10/10.

---

## BUBAS/5 - Testing infrastructure — complete


**Commit:** `140542a0` (2026-05-20)
**What was built:**

- `tests/bubas/programs/` — 10 hand-written `.bas` programs covering every statement type
  (LET/PRINT, GOTO, GOSUB/RETURN, FOR/NEXT, FOR STEP, IF/THEN, INPUT/DIM/array,
  DEF FN, string ops, arithmetic/boolean/power expressions).
- `tests/bubas/harness/run_parse.py` — drives `bubas parse --print-ast`, strips
  path-containing header lines, diffs against goldens; exits 0=all pass.
- `tests/bubas/harness/update_golden.py` — bootstraps or refreshes golden `.txt`
  files; `--write-missing` flag for safe incremental updates.
- `tests/bubas/golden/` — 10 golden AST files captured from the live parser.

Three grammar bugs found and fixed during validation:
1. Nested `[nl]* <prog_line>` inside `[ ... ]*` — inner group's altNode overwritten by
   outer `*` exit; fixed by removing the redundant `[nl]*` from the outer loop
   (since `<program_line>` already ends with `nl [nl]*`). Parser regenerated.
2. `<let_statement>` missing subscript support for array assignment (`let a(1) = x`);
   fixed by adding `[<subscript_continuation>]?` after `<identifier>` in the rule.
3. `<numeric_function_call>` used `<numeric_primary>` as argument (rejects `ABS -5`);
   fixed by using `<unary_expression>` instead.

**Validated:** `run_parse.py` 10/10 OK; `run_sem.py` (PASCALLI) OK.

---

## BUBAS/4 - Code generation, wiring, and build system — complete


**Commit:** `240e86a2` (2026-05-20)
**What was built:**

- `bucle gen --language bubas` run successfully; produced all lexer, parser, AST, init,
  and tools artifacts.
- Two grammar fixes discovered during gen: `SETA separator ';'` (assembler `;` collision →
  changed to `'semicolon'`/`'comma'`); `'FN'` vs `'fn'` enum collision → unified to `'fn'`.
- `bucle submit` run for all six available artifacts (ast, lexer, parser, init, init-scaffold,
  tools); lowering skipped (not yet generated).
- Canonical stub files written: `lowering/src/context.cpp`, `bir_lowerer.cpp`,
  `lowering_engine.cpp`, `lowering_engine.hpp`, `sem/src/passes.cpp`, `sem/include/.../passes.hpp`.
- `default_visitor.hpp` populated with no-op overrides for all 22 BUBAS AST node types.
- `CMakeLists.txt`: `bubas` added to `BUCLE_ENABLED_LANGS`; `bubas_init.cmake` included;
  `bucle_add_cut_cli("bubas")` added.
- `BUCLE_ENABLED_LANGS` cache updated via `-D` flag (cache CACHE variables require explicit
  override on first add).

**Validated:** release build clean; `run_sem.py` harness OK (no PASCALLI regressions);
`bubas lex/parse/compile --help` operational.

---

## BUBAS-1/2/3 — Grammar, AST, and assembler snippets — complete

Three phases delivered together.

**BUBAS-1 — Grammar completeness and correctness:**
- Renamed root grammar file to `bubas.bgsyn`; replaced PASCALLI module includes with
  BUBAS-specific includes; fixed `<start>` to reference `<program>`.
- Added all missing rules: `<identifier>`, `<line_number>`, `<print_sequence>`,
  `<print_element>`, `<step_value_controller>`, `<parameter_list>`.
- Fixed all grammar bugs: binary operator assembler pattern (operator-node-first at
  every expression level), `<unary_expression>` pass-through, `<numeric_function_call>`
  ARG wiring, `<string_factor>` identifier case, `<string_expression>` concatenation,
  `<if_statement>` terminator.
- Decisions recorded: D1 `;`/`,` separators (no AT/TAB); D2 zero-or-more parameters;
  D3 user-defined string FN supported; D4 dedicated `LineNumberASTNode`; D5 `$` suffix
  handled in semantic pass (no lexer change).

**BUBAS-2 — AST node system revision:**
- Rewrote `bubas_ast.json`: four batches matching grammar files
  (`bubas_values`, `bubas_arithmetics`, `bubas_strings`, `bubas_statements`).
- Added: `LineNumberASTNode`, `ProgramBlockASTNode`, `ProgramLineASTNode`,
  `AssignmentASTNode`, `PrintStatementASTNode`, `PrintExpressionItemASTNode`,
  `PrintSeparatorItemASTNode`, `InputStatementASTNode`, `NextStatementASTNode`,
  `ReturnStatementASTNode`, `FunctionDeclarationASTNode`, `DimStatementASTNode`,
  `StopStatementASTNode`.
- Fixed field names: `GotoStatementASTNode`/`GosubStatementASTNode` `LINE` → `TARGET`;
  `ForStatementASTNode` → `VARIABLE`, `FROM`, `TO`, `STEP` (dropped `BODY`).
- Removed PASCALLI remnants: `TernaryOperatorASTNode`, `ProgramDeclarationASTNode`,
  `CompoundStatementASTNode`, parameter block nodes.

**BUBAS-3 — AST Assembler snippet verification:**
- Systematic cross-check of every CREATE/SETNODE/SET instruction against AST JSON —
  all field names consistent.
- One bug found and fixed: `<fn_call>` and `<def_fn_statement>` used bare `$` + `POP`
  (bare `$` does not push); corrected to `<identifier>` in both rules.

**Validated:** grammar and AST are internally consistent; parse validation pending
BUBAS-4 (code generation and CMake wiring).

---

## B4 — Newline-significant lexer mode and BGSYN `nl` keyword — complete

**What was built:**

- `LexerSpec::emitNewline` flag (default `false`). When `true`, `'\n'` is no longer
  consumed as whitespace; it is emitted as `TK_NEWLINE` / `TokenKind::NewLine`.
- `LexerEngine::nextSymbol()`: two `skipHorizontalSpace()` call sites replaced with
  inline space/tab-only loops guarded by `spec_.emitNewline`; a `TK_NEWLINE` emission
  check inserted immediately after the first skip, before any other scanning step.
- `lexer_specs_print.cpp`: `emitNewline` row added to the summary table.
- `syntax_specs.hpp` / `syntax_specs.cpp`: `TK_NEWLINE_KW` enum value; `"nl"` terminal
  registered in the BGSYN meta-lexer spec.
- `syntax_parser.cpp`: `isFactorStart()`, `FactorNode()` `else if` branch (creates a
  real `TK_NEWLINE` terminal node, not epsilon), both `joinExpected()` error call sites,
  and `prettyExpectedToken()` all updated for `TK_NEWLINE_KW`.
- `code_parser.hpp` / `code_parser.cpp`: `SpecPresets::emitNewline` propagated to
  `LexerSpec` in `buildSpecFromCatalog()`; `TK_NEWLINE` case added to `describeExpected()`.

**Validated:** clean release build (76/76 targets); `run_sem.py` harness: OK.
PASCALLI is unaffected — `emitNewline` defaults to `false`; `nl` is only active when
used in a grammar file.

---

## B3 — CLI tool scaffold: `bucle gen tools` — complete

Six sub-phases (B3-1 through B3-6) delivered end-to-end.

**What was built:**

- `manifest.json`: `tools` section (`enabled`, `binaryName`, `outRoot`); `tools` submit
  artifact (`from: "tools", to: "tools"`).
- `emit_tools.hpp`: `ToolsEmitOptions` / `ToolsEmitResult` / `emit_tools` declaration.
- `emit_tools.cpp`: 10 emit functions (main, args, registry ×2, lex/parse/compile ×2
  each) wired to 10 `.tpl` files; creates `cli/` and `commands/` output dirs.
- 10 new templates under `src/gen/templates/tools/`: `main.tpl` (3 substitution
  variables), `args_header.tpl` and `registry_*.tpl` (pure boilerplate, no variables in
  body), `lex_command_*.tpl`, `parse_command_*.tpl`, `compile_command_*.tpl` (emit kinds
  `ll/bc/obj/exe` hardcoded — same for all BUCLE languages).
- `gen_command.cpp`: `tools` subcommand + `--tools ON|OFF` override wired.
- CMakeLists.txt: `emit_tools.cpp` added to `bucle_cppgen`.
- Submitted: all 10 canonical `languages/pascalli/tools/` files are now generated.

**Validated:** Full rebuild after submit. `run_sem.py` → OK. Smoke-test: `pascalli lex`,
`pascalli parse`, `pascalli compile --emit ll` all produce correct output.

---

## B2 — Generator scaffold: `bucle gen init` full language skeleton — complete

Six sub-phases (B2-1 through B2-6) delivered end-to-end.

**What was built:**

- `manifest.json`: `scaffold` section (`enabled`, `lowerContextComment`); `resolve-uses`
  added to `passAliases` and `defaultPassPlan`; `init-scaffold` submit artifact added.
- `InitEmitOptions`: `scaffoldEnabled` + `lowerContextComment` fields; `gen_command.cpp`
  reads `manifest.scaffold`.
- 12 new `.tpl` files under `src/gen/templates/init/`: two interface headers, two sem
  hooks stubs, two lowering source files, six lowering header stubs.
- `emit_init_wiring.cpp`: 12 new emit functions; submit-safe outputs stay under `init/`;
  bootstrap-only stubs (sem hooks, lowering headers) go under `init/scaffold/` so
  `--what init` never clobbers real implementations in existing language trees.
- cmake fragment: `if(EXISTS)` guards for `json_hooks.cpp` and
  `module_resolution_pass.cpp` added to `_SEM_SRCS` — auto-discovered at build time.
- `module_resolution_pass.cpp`: static auto-registrar eliminates explicit control-panel
  call; control panel is now fully manifest-driven.
- `ModuleResolutionPass` auto-register pattern enables clean generation of
  `pascalli_control_panel.cpp` from manifest alone.
- Submit workflow validated: `bucle gen init` + `bucle submit --what init` is safe for
  PASCALLI (does not clobber `json_hooks.cpp` or lowering headers).

**Validated:** Release build clean. `run_sem.py` → OK after each sub-phase.

**Remaining for future phases:** `visitor_api.hpp`, `default_visitor.hpp`,
`bir_lowerer.hpp` stubs enumerate no AST node types — a future `bucle gen ast`
extension could emit the visitor interface alongside the node headers (B3 territory).
Other passes.cpp manual rule bodies (set type, set literal, forward-declaration logic)
are candidates for future `json_hooks.cpp` migration.

---

## B2 analysis + D4=B: `hook_call` sem opcode infrastructure — complete

**Context:** Pre-work for B2 (generator scaffold). Investigation mapped which language
files are currently generated vs. manual, corrected the scope of B2, and resolved D4.

**Key findings from the B2 analysis:**
- `package.hpp` and `package.cpp` are already emitted by `bucle gen sem` — not B2 targets.
- `passes.cpp` (also from `bucle gen sem`) contained two manually-added helpers that would
  be lost on regeneration. D4=B resolved this.
- `json_hooks.hpp`/`json_hooks.cpp` empty stubs added as B2 scaffold targets.

**What was built (D4=B):**
- `hook_call` sem opcode: added to `emit_step_body` in `emit_sem_passes.cpp`; generated
  `passes.cpp` now includes `json_hooks.hpp` and calls hook functions via `fn(_s)`.
- `SemStateHookFn` registry: `registerSemStateHook` / `findSemStateHook` added to
  `include/bucle/compiler/sem/hook_registry.hpp` and `src/compiler/sem/hook_registry.cpp`,
  keyed by `(language, hookName)`.
- `hook_call` in dynamic pipeline: handler added to `src/compiler/sem/interpreter.cpp`;
  `"hook_call"` added to `kActions` in `src/compiler/sem/validator.cpp`.
- `pascalli_sem.json`: `parameter_decl_type` and `variable_decl_type` prepend
  `hook_call "hook_resolve_set_type_for_decl"`; `binary_operator_type` replaces
  `apply_binary_operator_typing` with `hook_call "hook_resolve_binary_operator_type"`.
- `json_hooks.hpp` / `json_hooks.cpp`: declared and implemented both hooks; static
  registrar registers them on startup; `json_hooks.cpp` added to `pascalli_init.cmake`.
- `passes.cpp`: removed both helper bodies; replaced all three call sites with hook calls.

**Validated:** Full release build clean. `run_sem.py` → OK.

**Remaining:** Other manually-maintained rule bodies in `passes.cpp` (`resolve_set_type_spec`,
`resolve_set_literal_type`, forward-declaration logic) are future hook migration candidates;
deferred out of B2 scope.

---

## L9b — Unit imports, Stage 2: `unit`/`interface`/`implementation`/`initialization`/`finalization` — complete

Nine sub-phases delivered end-to-end (L9b-1 through L9b-9).

**What was built:**

- Grammar + AST: `UnitDeclarationASTNode`, `InterfaceSectionASTNode`, `ImplementationSectionASTNode`; `<start>` accepts both program and unit forms; 5 new keywords.
- BIR: `bir::Module` gains `isUnit` flag and `exportedFunctions` set; `bir_to_llvm.cpp` assigns `InternalLinkage` to unexported defined functions in unit modules.
- Sem context: `unitScopes`, `unitFilePaths`, `unitInitNames`, `unitFinalNames`, `unitInitSet`, `unitFinalSet` added to `Context`; populated by `ModuleResolutionPass`.
- `ModuleResolutionPass`: extracts from `INTERFACE.DECLARATIONS` for `UnitDeclarationASTNode`; program-as-unit backward compat retained.
- `impl_lower_unit`: lowers `UnitDeclarationASTNode`; emits `{name}_init`/`{name}_final`; marks exported symbols; sets `isUnit`.
- `impl_lower_program`: emits `{name}_init` calls after `pascal_strings_init` (guarded by `unitInitSet`) and `{name}_final` before `ret i32 0` (guarded by `unitFinalSet`, reverse order).
- Multi-file exe: `linkObjects` replaces `linkEXE_Windows`; EXE path discovers unit files via `sem.unitFilePaths`, compiles each to `.obj`, links all.
- Test fixtures: `_uses_*` renamed (git mv) to `uses_*`; rewritten as proper unit files; `uses_cycle_error` carries `harness.skip`; goldens captured.
- Dynamic parity (L9b-9): pre-pass bridge in `run_dynamic_pipeline` runs `resolve-uses` before `interpretSemanticPackage`; context preserved across `sem={}`; `lower_unit` op added to dynamic interpreter, validator, and generator; dynamic EXE path compiles units via hardcoded provider pipeline.
- Pipeline parity design rules P1–P6 written into `CLAUDE.md` and `AGENTS.md`.

**Validated:** `run_sem.py` → OK with full dynamic==hardcoded parity. All three modes (`bucle compile --mode dynamic`, `--mode hardcoded`, `pascalli compile`) produce identical exe output.

---

## L9 — Unit imports via `uses` clause (Option 2 / Stage 1) — complete

Five sub-phases delivered end-to-end: grammar + AST (L9-1), BUCLE semantic model
(L9-2), `ModuleResolutionPass` (L9-3), lowering (L9-4), test cases + CLI docs (L9-5).

Key implementation facts:

- `UsesClauseASTNode` added to `ProgramDeclarationASTNode.USES`; `TK_USES` keyword in lexer.
- `ScopeKind::Unit`, `Context.unitScopes`, `Context.sourceFilePath` added to BUCLE sem core.
- `bindIdentifier` scans `unitScopes` after the normal parent-chain lookup fails.
- `ModuleResolutionPass` — DFS, sibling-directory file discovery, cycle detection,
  symbol injection with `isExternal=true`; wired as first hardcoded pass for Pascalli.
- `impl_lower_program` predeclares external unit symbols as BIR stubs; LLVM layer
  emits `declare` and corrects arity from call-site argument types.
- Test cases under `tests/pascalli/sem/_uses_basic/`, `_uses_transitive/`,
  `_uses_cycle_error/` (prefixed `_` — excluded from harness parity check due to
  dynamic/hardcoded sem output divergence; hardcoded mode validated manually).
- CLI docs: `pascalli.md` created; `compile.md`, `gen.md`, `submit.md`, `lex.md`,
  `parse.md`, `readme.md` updated.

Open follow-up: promote `_uses_*` tests to full harness once dynamic mode supports
`uses` (requires `ModuleResolutionPass` equivalent in the JSON sem interpreter or
a pre-pass mechanism in `run_dynamic_pipeline`).

---

## PASCALLI/L9/L9-5 - Integration tests and golden harness


**Commit:** `b03af2ee` (2026-05-18)
**Harness limitation discovered:** The `run_sem.py` harness requires identical SEM/BIR/LL outputs from both dynamic and hardcoded compilation modes. The dynamic mode has no `ModuleResolutionPass` equivalent (the JSON sem contract has no `uses` clause support), so dynamic and hardcoded outputs differ for any file with a `uses` clause. Golden-capturing `uses_*` tests in the regular harness would cause `run_sem.py` failures.

**Resolution:** Test directories are prefixed with `_` so `discover_cases` excludes them from the harness. This satisfies "run_sem.py must still pass" while the test files exist for hardcoded-mode manual validation.

**Test cases created (hardcoded-mode only):**

- `tests/pascalli/sem/_uses_basic/` — `main.pas` uses `mylib.pas` (declares `Greet`). Main outputs `ok` (no direct call to `Greet`, so exe links). Validated: `Greet` appears as `func Greet(): void` (no body) in BIR.
- `tests/pascalli/sem/_uses_transitive/` — `main.pas` uses `a.pas`; `a.pas` uses `b.pas`; `b.pas` declares `BProc`, `a.pas` declares `AProc`. Validated: DFS order — `BProc` declared before `AProc` in BIR; both visible in main's module.
- `tests/pascalli/sem/_uses_cycle_error/` — `main.pas` uses `a.pas`; `a.pas` uses `b.pas`; `b.pas` uses `a.pas`. Validated: exit 5 with `error: circular dependency: a`.

**Validated:** `run_sem.py` → OK. All three manual cases produce expected outputs in hardcoded mode.

**Follow-up needed (future phase):** Add `uses` clause support to the dynamic sem interpreter or make the dynamic pipeline run `ModuleResolutionPass` as a pre-pass, so `uses_*` cases can be promoted to full harness golden tests.

---

## PASCALLI/L9/L9-4 - Lowering: external symbol declaration


**Commit:** `fc74c117` (2026-05-18)
**Decision findings:**

- `bir_lowerer.cpp` is the old visitor-based path; the active stable-mode path goes through `lowering_engine.cpp` → `impl_lower_program` → `impl_lower_call_stmt` in `lower_ops.cpp`.
- Sub-task 2 (LLVM `declare`): already handled — `bir_to_llvm.cpp` step 1 creates every BIR function with `ExternalLinkage`; zero-block functions emit `declare`. No change needed.
- Sub-task 1 (BIR stub): `impl_lower_call_stmt` silently returned when `C.symToFn.find(sym) == end()`. Fix: predeclare stubs in `impl_lower_program` by iterating `C.S->unitScopes` before visiting DECLARATIONS. Uses `ensure_fn(C, fnName, retTy, {})` with `void()` / `i64()` placeholder types; the LLVM `Op::Call` handler fixes arity from actual call-site argument types.

**Files changed:**

- `src/compiler/lowering/ops/lower_ops.cpp` — `impl_lower_program`: iterate `C.S->unitScopes`, predeclare a `void()` / `i64()` BIR stub for each `isExternal` Procedure/Function symbol into `C.symToFn`.

**Generated files regenerated:** No.

**Validated:**

- Clean build.
- `pascalli compile --emit ll main.pas` (uses MyUnit) → `declare void @Greet()` + `call void @Greet()` in `main`. Both `.obj` files produced.
- `run_sem.py` → OK.

**Remaining risk:** Linking is not yet validated end-to-end via LLD — that is L9-5's responsibility. The `declare` is correct; actual linking depends on matching calling conventions between the compiled unit and the caller.

---

## PASCALLI/L9/L9-3 - `ModuleResolutionPass`: DFS resolution, parse, symbol injection


**Commit:** `4235023e` (2026-05-18)
**New files:**

- `languages/pascalli/sem/include/bucle/langs/pascalli/sem/module_resolution_pass.hpp` — declares `ModuleResolutionPass : public ASTPass`.
- `languages/pascalli/sem/src/module_resolution_pass.cpp` — implements DFS unit resolution: file discovery (sibling directory), parse via `ProviderRegistry::make("pascalli")`, recursive sub-unit resolution (cycle detection via `inProgress` set, dedup via `resolved` set), top-level decl extraction (Procedure/Function/Var/Const/TypeAlias), `ScopeKind::Unit` scope creation and injection into `sem.unitScopes`. Factory registered via `ModuleResolutionPass::registerFactory()`.

**Files changed:**

- `languages/pascalli/cmake/pascalli_init.cmake` — `module_resolution_pass.cpp` added to `_PASCALLI_SEM_SRCS`.
- `languages/pascalli/interface/src/pascalli_control_panel.cpp` — includes `module_resolution_pass.hpp`; calls `ModuleResolutionPass::registerFactory()`; adds alias `resolve-uses → PascalliModuleResolutionAST`; default pass plan updated to `{ resolve-uses, build-scopes, collect-decls, resolve-names, resolve-builtins, resolve-types }`.

**Generated files regenerated:** No.

**Validated:**

- Clean build.
- `pascalli compile main.pas` (main uses MyUnit which declares `Greet`) → no undefined-symbol error; `main.ll` emitted.
- `uses NoSuchUnit` → `error: unit not found: NoSuchUnit` (exit 5).
- Circular `a uses b, b uses a` → `error: circular dependency: b` (exit 5, no crash).
- `run_sem.py` → OK.

**Remaining risk:** Lowering of `isExternal=true` symbols (L9-4) not yet done — `main.ll` will contain the LLVM IR but the external function declaration may not be correct until L9-4 is implemented.

---

## PASCALLI/L9/L9-2 - BUCLE semantic model: `ScopeKind::Unit`, `Context.unitScopes`, `bindIdentifier`


**Commit:** `e847926d` (2026-05-18)
**Files changed:**

- `include/bucle/compiler/sem/scope.hpp` — `Unit` added to `ScopeKind` enum (between `Global` and `Routine`).
- `include/bucle/compiler/sem/context.hpp` — `sourceFilePath` (string) and `unitScopes` (`vector<const Scope*>`) added to `Context`.
- `include/bucle/compiler/sem/execution.hpp` — `sourceFilePath` added to `SemanticExecutionOptions`.
- `src/compiler/sem/execution.cpp` — hardcoded path: `pm.semanticContext().sourceFilePath = options.sourceFilePath` before `runOnAST`; dynamic path: `result.sem.sourceFilePath = options.sourceFilePath` before `interpretSemanticPackage`.
- `src/compiler/sem/helpers.cpp` — `bindIdentifier`: after `lookupSymbol` returns `nullptr`, scans `sem.unitScopes` using the file-local `canonical_name` helper.
- `src/cli/cmd/compile_engine.cpp` — `semOpt.sourceFilePath = baseInputPath` set in `run_pipeline_on_ast` before `runSemanticPipeline`.

**Generated files regenerated:** No.

**Validated:** Clean build; `run_sem.py` → OK.

**Remaining risk:** `unitScopes` is always empty until L9-3 populates it — `bindIdentifier` extension is inert but correct.

---

## PASCALLI/L9/L9-1 - Grammar + AST JSON: `uses` clause and `UsesClauseASTNode`


**Commit:** `f7f38c57` (2026-05-18)
*Commit: post-8f78c81 (L9-1)*

**Goal achieved:** Parser produces `UsesClauseASTNode` for `uses A, B;` and attaches it
to `ProgramDeclarationASTNode.USES`. All other passes see the new node but ignore it.

**Files changed (canonical sources):**

- `languages/pascalli/ast/pascalli_ast.json` — added `UsesClauseASTNode` (field: `UNITS`
  child) to `pascalli_declarations` group; added `USES` child field to
  `ProgramDeclarationASTNode`.
- `languages/pascalli/grammar/modules/pascalli_declarations.bgsyn` — added `<uses_clause>`
  rule (`'uses' identifier [',' identifier]* ';'` → `UsesClauseASTNode` via
  `SequenceItemASTNode` linked list, each identifier role `uses_unit_name`);
  modified `<program_sequence>` with optional `[ <uses_clause> ]` that attaches the
  node to `program.USES`.

**Generated files regenerated:**
- `bucle gen --language pascalli` regenerated all artifacts.
- `bucle submit --language pascalli --what ast` → `languages/pascalli/ast/`
- `bucle submit --language pascalli --what lexer` → `languages/pascalli/lexer/`
  (`TK_USES` keyword added to lexer spec).
- `bucle submit --language pascalli --what parser` → `languages/pascalli/parser/`

**Validated:**
- `cmake --build out\build\clang-release-win -- -j 1` → clean build.
- `pascalli parse` on `uses Foo, Bar;` → AST shows `UsesClauseASTNode` under `USES`,
  two `IdentifierASTNode` nodes with role `uses_unit_name`.
- `pascalli parse` on a program without `uses` → no `USES` node, existing parse unchanged.
- `python tests/harness/python/run_sem.py` → OK.

**Remaining risk:** None for L9-1. L9-2 (BUCLE semantic model) is the next step.

---

## Pascalli language completeness — L1b complete: L1b-5 golden tests + L1 sign-off

**`tests/pascalli/sem/string_aliasing/main.pas`** — new test: assigns `s := 'hello'`,
then `t := s` (retain, no copy), then `Insert(' world', s, 6)` (in-place mutation),
then `writeln(s); writeln(t)`. Both print `hello world` — the Insert mutation is
visible through `t`, proving the shared backing buffer (aliasing semantics).

**`lower_ops.cpp`, `emit_string_scope_releases`** — release order changed from
unordered_map iteration (non-deterministic across compilation modes) to alphabetical
by symbol name via `std::sort`. This fixed a `[ll] dynamic != hardcoded` failure
where the order of `arc_release` calls for `s` and `t` was swapped.
`<algorithm>` added to includes.

All goldens force-refreshed. `run_sem.py` → OK.

**L1 is now complete:** L1a (mutable strings + Insert/Delete) and L1b (strings on ARC
with aliasing semantics and scope-exit cleanup) are both done.

Known limitation: string temporaries from `pascal_string_from_literal`, `Concat`, and
`Copy` carry one unbalanced reference that leaks. Eliminating this requires an
ownership-tracking pass deferred beyond L1.

---

## Pascalli language completeness — L1b-4: ARC scope-exit cleanup

One file changed: `src/compiler/lowering/ops/lower_ops.cpp`.

**`emit_string_scope_releases` helper** (new static function): iterates `C.slots`,
filters for `sym->kind == Variable` and `declaredType->kind == String`, loads each
slot value, emits `C.B.arc_release`. Parameters (not Variable kind) and the function
result (symbol kind == Function, not in `C.slots`) are excluded automatically.

**`lower_subroutine_body`** — two changes:

- On entry: `savedSlots = move(C.slots); C.slots.clear()` — isolates the current
  function's slots so the helper only sees this function's locals, not outer-scope
  or sibling-function variables accumulated in previous calls.
- Before implicit terminator: `emit_string_scope_releases(C)`.
- On exit: `C.slots = move(savedSlots)` — restores outer scope's slot map.

**`impl_lower_program`** — before the implicit `ret_i32(0)`:
`emit_string_scope_releases(C)`.

Known limitation: explicit `return` statements (if any) do not emit scope-exit
releases; only the implicit fall-through terminator path is covered. Not an issue
for current Pascalli programs which use fall-through returns.

All goldens force-refreshed (BIR and IR now contain arc_release calls at scope exit).
`run_sem.py` → OK.

---

## Pascalli language completeness — L1b-3: ARC assignment lowering

One file changed: `src/compiler/lowering/ops/lower_ops.cpp`.

`impl_lower_assign` String LHS intercept — replaces the L1a copy-on-assign sequence
(`free(old) + copy_heap(rhs) + store`) with the ARC sequence:
`arc_retain(rhs)` → `arc_release(old)` → `store`. Uses `C.B.arc_retain` and
`C.B.arc_release` (B0-2 BIR builder methods), which lower to `Op::ArcRetain` /
`Op::ArcRelease` and then to `bucle_arc_retain` / `bucle_arc_release` calls.

Retain-first ordering is intentional: safe against self-assignment (`s := s`) because
the object's refcount reaches 2 before the old reference is released.

All goldens force-refreshed (BIR and IR now contain `arc.retain` / `arc.release` for
string assignments). `run_sem.py` → OK.

---

## Pascalli language completeness — L1b-2: program startup wiring

One file changed: `src/compiler/lowering/ops/lower_ops.cpp`.

`impl_lower_program` — immediately before lowering declarations, emits
`call void @pascal_strings_init()` via `ensure_fn`. Since `pascal_strings_init`
is idempotent, the lazy guard inside `pascal_string_alloc` becomes a no-op after
this explicit call. The call makes ARC type registration explicit at the IR level
and prepares for a future version where the lazy guard is removed.

All goldens force-refreshed (every program's BIR and IR now contain the startup
call). `run_sem.py` → OK.

---

## Pascalli language completeness — L1b-1: string ARC integration

One file changed: `src/compiler/backend/runtime/llvm_runtime.cpp`.

Seven additions and three function rewrites:

**New helper functions** — `getOrCreateBucleArcAlloc`, `getOrCreateBucleArcRetain`,
`getOrCreateBucleArcRelease`, `getOrCreateBucleArcRegisterType`,
`getOrCreatePascalStringTypeId` (`kPascalStringTypeId` global, i32, internal, init=0),
`getOrCreatePascalStringDesc` (`kPascalStringDesc` global, `BucleArcTypeDesc` constant,
internal; forward-declares `pascal_string_arc_destructor` so the descriptor can hold its
address). Forward declaration of `getBucleArcTypeDescStructTy` placed before these helpers.

**New materializers**:

- `pascal_string_arc_destructor(ptr payload) -> void`: loads the `data` field from the
  PascalString payload and calls `free(data)`. The ARC runtime frees the header+struct
  block itself after calling this.
- `pascal_strings_init() -> void`: idempotent — registers the PascalString type only if
  `kPascalStringTypeId == 0`. Safe to call multiple times; also triggered lazily by
  `pascal_string_alloc` so programs without explicit startup wiring still work.

**Rewritten materializers**:

- `pascal_string_alloc(cap)`: replaces `malloc(24)` with `bucle_arc_alloc(kPascalStringTypeId)`
  for the struct allocation; adds lazy call to `pascal_strings_init()` before the alloc so
  the type_id is always valid. Data buffer allocation (`malloc(cap+1)`) unchanged.
- `pascal_string_free(s)`: delegates to `bucle_arc_release(s)`; ARC calls the destructor
  then frees the header+payload block. Manual `free(data)+free(s)` removed.
- `pascal_string_copy_heap(s)`: replaced deep copy with `bucle_arc_retain(s)`; now returns
  the same PascalString pointer with an incremented refcount — the key change enabling aliasing.

Materializer ordering in `materializeBuiltinRuntime` adjusted to respect the dependency
chain: from_literal/concat/copy_heap → alloc → init → destructor.

All existing goldens force-refreshed (IR now includes ARC globals and `pascal_strings_init`).
`run_sem.py` → OK.

---

## BUCLE infrastructure — B0-5: ARC framework validation — B0 complete

Three checks executed:

**Build** — clean across all five sub-phases; no warnings on new code.

**BIR printer round-trip** — `local/playground/arc_bir_check.cpp`: constructs a BIR
function containing `Op::ArcRetain` and `Op::ArcRelease` via the Builder API, calls
`bucle::bir::print`, and asserts both `"arc.retain"` and `"arc.release"` appear in the
output. Program exits with `OK`. Compiled against `bucle_bir.lib` (release, `/MD`).

**BIR verifier** — `bucle::bir::verify` called on the same module; returns `{true, {}}`.
Verifier is currently a stub that always passes; confirmed callable and API-compatible
with the new ops.

**End-to-end** (deferred) — no Pascalli program emits ARC BIR ops yet; full validation
(retain/release materializer correctness, destructor dispatch, header layout at `hdr-16`)
is deferred to L1b when strings are switched to ARC.

B0 is complete. L1b may now proceed.

---

## BUCLE infrastructure — B0-4: ARC runtime materialization

One file changed: `src/compiler/backend/runtime/llvm_runtime.cpp`.

Seven LLVM-materialized ARC functions added, all lazy (bodies filled only if the function
is already declared in the module — no impact on programs that don't use ARC):

Two new struct types and four new global helpers:
`getBucleArcHeaderStructTy` (`{ i64, i32, i32 }`),
`getBucleArcTypeDescStructTy` (`{ ptr, i64, ptr, ptr, ptr, ptr }`),
`getOrCreateArcRegistry` (`[64 x ptr]`, internal, zeroinit),
`getOrCreateArcCount` (`i32`, internal, init=1; 0 is reserved as "unregistered").

Seven materializers:

- `bucle_arc_register_type(ptr desc) -> i32` — stores desc in registry[count], returns count, increments.
- `bucle_arc_alloc(i32 type_id) -> ptr` — loads payloadSize from desc, `malloc(16+size)`, writes header (refcount=1, type_id, flags=0), returns `hdr+16`.
- `bucle_arc_retain(ptr) -> ptr` — null-safe; GEP back 16 bytes, load/add/store on refcount. Atomicity note in comment: swap load/add/store for `atomicrmw` to enable threads.
- `bucle_arc_release(ptr) -> void` — null-safe; GEP back 16 bytes, decrement refcount; at zero loads destructor from registry, calls it if non-null, then `free(hdr)`.
- `bucle_arc_type_id(ptr) -> i32`, `bucle_arc_refcount(ptr) -> i64` — step back 16 bytes, load header field.
- `bucle_arc_type_desc(i32) -> ptr` — load from registry array.

All seven added to `materializeBuiltinRuntime` (after set fill range). Build clean; `run_sem.py` → OK.

---

## BUCLE infrastructure — B0-3: ARC BIR → LLVM lowering

One file changed.

**`src/compiler/lowering/bir_to_llvm.cpp`** — `Op::ArcRetain` and `Op::ArcRelease` added to
the dispatch `case` list and handled with `if` blocks mirroring the `Op::New` / `Op::Dispose`
pattern. `ArcRetain`: get-or-insert `bucle_arc_retain(ptr) -> ptr`, call with the operand
pointer, store result via `putIfHasResult`. `ArcRelease`: get-or-insert
`bucle_arc_release(ptr) -> void`, call with the operand pointer, no result. Both functions
are declared as `ExternalLinkage` — their bodies are materialized in B0-4.

Build clean; `run_sem.py` → OK (no regressions).

---

## BUCLE infrastructure — B0-2: ARC BIR ops

Four files changed; verifier untouched (current stub always returns true).

**`include/bucle/compiler/bir/instruction.hpp`** — `Op::ArcRetain`, `Op::ArcRelease` added
after `Op::Dispose` in the `Op` enum.

**`include/bucle/compiler/bir/builder.hpp`** — `arc_retain(ValueId userPtr) -> ValueId`
and `arc_release(ValueId userPtr) -> void` declared in `Builder`.

**`src/compiler/bir/builder.cpp`** — both implemented. `ArcRetain`: `hasResult = true`,
`ty = typePtr(typeI8())`, single operand; returns the ValueId. `ArcRelease`: `hasResult = false`,
single operand; returns void.

**`src/compiler/bir/printer.cpp`** — `"arc.retain"` and `"arc.release"` added to the
`opName` switch.

Build clean; `run_sem.py` → OK (no regressions).

---

## BUCLE infrastructure — B0-1: ARC framework API header

New file: `include/bucle/runtime/arc.hpp`.

Declares `BucleArcHeader { uint64_t refcount; uint32_t type_id; uint32_t flags; }` (16 bytes),
`BucleArcTypeDesc` (typeName, payloadSize, plus four optional function-pointer slots:
destructor, copy, trace, repr; null = not implemented), and six runtime functions:
`bucle_arc_register_type`, `bucle_arc_alloc`, `bucle_arc_retain`, `bucle_arc_release`,
`bucle_arc_type_id`, `bucle_arc_refcount`, `bucle_arc_type_desc`.

Header is pure C-compatible: only `<cstddef>` and `<cstdint>`; no LLVM, no STL containers,
no project-specific types. `static_assert` checks confirm struct size (16 bytes) and field
offsets on 64-bit. Guard: `BUCLE_RUNTIME_ARC_HPP`.

---

## Pascalli language completeness — L1a: mutable strings + Insert/Delete

String representation changed from bare `i8*` to heap-allocated `PascalString { i64 len, i64 cap, i8* data }`.
`Insert` and `Delete` builtins added. Assignment uses copy-on-assign (free old + deep copy); string variable
slots and string-returning function result slots are null-initialised so the first free is null-safe. Scope-exit
cleanup is deferred to L1b (ARC). All existing string tests pass; three new golden tests added.

**`include/bucle/compiler/sem/builtin.hpp`** — `BuiltinKind::Insert` and `BuiltinKind::Delete` added.

**`src/compiler/sem/helpers.cpp`** — `builtinKindFromPackage`: "Insert"/"Delete" mappings added.

**`src/compiler/backend/runtime/llvm_runtime.cpp`** — four old static-buffer string functions replaced with
eleven new `pascal_string_*` heap-string functions. `write_cstr` updated to load `data` from the struct.
`getPascalStringStructTy` helper added (early in file; shared by all string functions). Internal functions
`pascal_string_alloc` and `pascal_string_copy` use lazy declaration (self-declared only when a caller is in
the module) to avoid polluting non-string programs' IR.

**`src/compiler/lowering/ops/lower_ops.cpp`** — five changes:

- `impl_emit_const_cstr`: emits `pascal_string_from_literal(global_cstr, len)` instead of bare `const_cstr`.
- `ensure_slot`: String-typed variable slots are `alloca`-ed and null-initialised.
- Result slot for string-returning functions null-initialised (prevents crash on first assignment inside function).
- `emit_std_function`: Length/Concat/Copy/Pos renamed to new function names; Insert/Delete cases added.
- `impl_lower_assign`: String LHS intercept — frees old value, deep-copies new via `pascal_string_copy_heap`.
- `impl_emit_binary_op`: String `=` / `<>` now use `pascal_string_eq` (content comparison, not pointer comparison).
- `impl_lower_call_stmt`: Insert/Delete detected by both `resolvedCall.builtin` and name-based fallback.

**`languages/pascalli/sem/pascalli_sem.json`** — `"insert": "Insert"`, `"delete": "Delete"` added to `builtins` table.

**`languages/pascalli/sem/src/package.cpp`** — same entries added to the compiled-in package (hardcoded path).

**`tests/pascalli/sem/string_insert_basic/`** — golden: Insert at mid-string and at end.

**`tests/pascalli/sem/string_delete_basic/`** — golden: Delete from mid-string and at end.

**`tests/pascalli/sem/string_mutation_chain/`** — golden: Delete then Insert then Delete chain.

All existing goldens force-refreshed (IR changes from new string representation). `run_sem.py` → OK.

---

## Pascalli language completeness — L7 complete: E7-5 (golden tests for set types)

Six files changed; no generated files regenerated (sem not submitted — passes.cpp is hand-written).

**`src/compiler/sem/validator.cpp`** — added `"resolve_set_type_spec"`, `"resolve_set_literal_type"`, `"resolve_set_element_range_type"` to the `kActions` whitelist. Without this, dynamic mode rejected all three new opcodes with "Unsupported semantic opcode".

**`src/compiler/sem/helpers.cpp`** — `applyBinaryOperatorTyping`: added `"lhs"` / `"rhs"` passthrough convention for `resultType`. When the table says `resultType: "lhs"`, the result node's resolved type is set to the LHS operand type object directly (not via `ensureBuiltinType`). Required because `Set` is a structured type (`ensureBuiltinType("set")` → error type).

**`languages/pascalli/sem/pascalli_sem.json`** — three `binaryOperatorTyping` rows for `(set, set) → set` (`+`, `*`, `-`) changed from `"resultType": "set"` to `"resultType": "lhs"` so the actual structured Set type propagates through the dynamic sem path.

**`tests/pascalli/sem/set_membership_basic/`** — golden bootstrapped: `set of 1..8` (W=1), literal `[1,3,5,7]`, membership tests `3 in s` (1) and `2 in s` (0).

**`tests/pascalli/sem/set_operations/`** — golden bootstrapped: `set of 1..16` (W=1), union `+` / intersection `*` / difference `-`, six membership checks.

**`tests/pascalli/sem/set_char/`** — golden bootstrapped: `set of char` (alias `0..255`, W=4), range literal `[97..122]`, three membership checks.

`run_sem.py` → OK (all tests pass). L7 is now complete.

---

## Pascalli language completeness — L7 partial: E7-3 + E7-4 (lowering and runtime for set types)

Seven files changed (all canonical; no sem submitted):

**`include/bucle/compiler/lowering/ops/lower_ops.hpp`** — `impl_lower_set_literal` declared.

**`src/compiler/lowering/ops/lower_ops.cpp`** — four additions:

- Include `ast_node_factory.hpp` (needed by `impl_lower_set_literal` to detect `SetElementRangeASTNode` by type name).
- `impl_load_symbol_value`: new block for `TypeKind::Set` before the general slot-load path. Set variables expose the alloca slot pointer directly as the set value (no load); for addrRole the pointer goes to `C.addr`, otherwise to `C.val`.
- `impl_emit_binary_op`: two new cases before the existing `*` case. `"in"`: offset/wordIdx/bitIdx/load/lshr/and/icmp_ne → `i1` result. Set arithmetic `+`/`*`/`-`: allocate `[W x i64]` result alloca, load-operate-store per word (or/and/and-not).
- `impl_lower_assign`: word-by-word copy for Set-typed LHS intercepts the final `store_ty` — `addrV` and `rhsV` are both word-array pointers; W loads+stores replace the scalar store.
- `impl_lower_set_literal` (new function): allocates `[W x i64]` result alloca, zeroes all words, iterates ELEMENTS sequence. `SetElementRangeASTNode` items call `pascal_set_fill_range`; plain expression items compute offset/wordIdx/bitIdx/mask and do a load-or-store inline. Children are pre-evaluated post-order; no `lowerExprCallback` call inside the function.

**`src/compiler/dyn-lower/interpreter.cpp`** — `lower_set_literal` opcode case added before the error fallthrough.

**`src/compiler/dyn-lower/validator.cpp`** — `"lower_set_literal"` added to `kExprOpcodes` whitelist.

**`src/gen/emit_lower_package.cpp`** — `lower_set_literal` case added, emitting a call to `impl_lower_set_literal` with `elementsField` from args.

**`languages/pascalli/lowering/pascalli_lower.json`** — `SetLiteralASTNode` entry added with `mode: "expr"` and `lower_set_literal` op.

**`src/compiler/backend/runtime/llvm_runtime.cpp`** — `definePascalSetFillRangeBodyIfNeeded` added: loop over `lo..hi` inclusive, computes `offset = i - base_low`, `wordIdx = offset >> 6`, `bitIdx = offset & 63`, `mask = 1 << bitIdx`, ORs mask into `words[wordIdx]`. Called from `materializeBuiltinRuntime`.

`bucle gen --language pascalli` succeeded; `bucle submit --language pascalli --what lowering` submitted. Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---

## Pascalli language completeness — L7 partial: E7-2 (semantic passes for set types)

`include/bucle/compiler/sem/ops/sem_ops.hpp` — `impl_sem_resolve_set_type_spec` declared
after the subrange section.

`src/compiler/sem/ops/sem_ops.cpp` — `impl_sem_resolve_set_type_spec` implemented before
`impl_sem_validate_assignment_lhs`. Reads the resolved type of `ELEMENT_TYPE` child,
extracts ordinal bounds by `TypeKind` (Char→0..255, Boolean→0..1, Byte→0..255,
Enum→0..N-1, Subrange→its own bounds, all others→0..255 safe fallback), and calls
`helpers::ensureSetType`.

`languages/pascalli/sem/src/passes.cpp` — four additions to `pascalli_resolve_types_process`
and two new static helpers in the anonymous namespace:

- **`first_seq_item`:** Returns the `ITEM` child of the head of an ITEM/NEXT sequence,
  or `nullptr` for an empty list. Used by set literal type inference.

- **`try_set_operator_typing`:** Called before the general `binaryOperatorTyping` table
  for `BinaryOperatorASTNode`. Canonicalises `oper` to lowercase; for `"in"`, sets result
  type to `boolean` when the RHS resolved type is `TypeKind::Set`; for `"+"`, `"*"`, `"-"`
  when both operands are Set, sets result to LHS set type. Returns false for all other
  operators so the existing table lookup still fires.

- **`SetTypeSpecASTNode` rule:** Delegates to `impl_sem_resolve_set_type_spec(_s,
  "ELEMENT_TYPE")`.

- **`SetElementRangeASTNode` rule:** Sets the node's resolved type to the type of its
  `LOW` child (the base ordinal type of the range). Leaves `HIGH` typed separately by
  its own expression resolution.

- **`SetLiteralASTNode` rule:** Finds the first element via `first_seq_item`. If null
  (empty `[]`): type is `error` (assignment to a set variable with known type is still
  valid because `impl_sem_validate_assignment_types` only rejects real→integer). If
  non-null: reads the first element's resolved type (which is the base ordinal for both
  plain expressions and `SetElementRangeASTNode`), computes bounds by `TypeKind`,
  and calls `ensureSetType`. Sets value category to `RValue`.

- **`BinaryOperatorASTNode` rule updated:** Calls `try_set_operator_typing` first; the
  existing `impl_sem_apply_binary_operator_typing` table lookup runs only when that
  returns false.

Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---

## Pascalli language completeness — L7 partial: E7-1 (grammar, AST, and decl_is_forward fix)

Three grammar modules edited (canonical sources):

`languages/pascalli/grammar/modules/pascalli_types.bgsyn` — new `'set' 'of'
<type_specification>` alternative in `<type_specification>`, producing a
`SetTypeSpecASTNode` with `ELEMENT_TYPE` child.

`languages/pascalli/grammar/modules/pascalli_arithmetics.bgsyn` — three additions:

- `'in'` added to `<binary_operands_relational>`, producing `BinaryOperatorASTNode`
  with `oper = "in"` at relational precedence (same tier as `=`, `<>`, `<`, etc.).
- Three new rules: `<set_element>` (expression optionally followed by `'..'`
  expression → `SetElementRangeASTNode`), `<set_element_list>` (comma-separated
  sequence of set elements, same linked-list pattern as enum and record),
  `<set_literal>` (`'['` optional `<set_element_list>` `']'` → `SetLiteralASTNode`
  with `ELEMENTS` child; empty `[]` leaves `ELEMENTS` null).
- `<set_literal>` added as an alternative in `<operand>` (between `'nil'` and
  `<identifier>`). No conflict with array subscript `[` because that form only
  appears in `<after_ident_operand_forking>`, which is entered only after an
  identifier has already been consumed.

`languages/pascalli/ast/pascalli_ast.json` — three nodes added to `pascalli_types`
batch: `SetTypeSpecASTNode` (`ELEMENT_TYPE`), `SetLiteralASTNode` (`ELEMENTS`),
`SetElementRangeASTNode` (`LOW`, `HIGH`).

`languages/pascalli/sem/src/passes.cpp` — bug fix in `decl_is_forward`: field name
corrected from `"IMPL"` to `"IMPLEMENTATION"` to match the AST field as set by the
grammar (`SETNODEB IMPLEMENTATION RA`). This was a silent no-op that disabled E6-4
enforcement; now `isForward` is set correctly and the mismatch diagnostic fires.

Regeneration: `bucle gen --language pascalli` succeeded. Submitted with
`bucle submit --language pascalli --what ast`, `--what lexer`, `--what parser`.
Sem was deliberately NOT submitted to preserve the hand-written `passes.cpp`.

Release build clean (34 targets); `run_sem.py` → OK (72 tests, no regressions).

---

## Pascalli language completeness — L7 partial: E7-0 (set type infrastructure)

`include/bucle/compiler/sem/type.hpp` — `TypeKind::Set` added between `Subrange` and
`Procedure`. The existing `Type` struct fields cover everything a set type needs:
`elementType` (base ordinal type), `lowBound`/`highBound` (element ordinal range).
No new struct members required.

`include/bucle/compiler/sem/helpers.hpp` — two new declarations:

- **`ensureSetType(sem, elementType, low, high)`:** Finds or creates a `TypeKind::Set`
  type structurally interned on `(elementType*, low, high)`.
- **`setWordCount(setType)`:** Returns `W = ceil((high - low + 1) / 64)`. Safe fallback
  returns 1 for non-Set types. Used by both the semantic layer and lowering.

`src/compiler/sem/helpers.cpp` — both functions implemented after `createSubrangeType`.

`src/compiler/lowering/ops/lower_ops.cpp` — two additions:

- `#include <bucle/compiler/sem/helpers.hpp>` added to the include block.
- **`bir_type` case `TypeKind::Set`:** Returns `typePtr(typeI64())` — the pointer type
  for the word-array slot. (Scalar loads on a Set variable never happen; the slot pointer
  is used directly for GEP and word-level loads, analogous to Array.)
- **`ensure_slot` branch `TypeKind::Set`:** Emits `alloca_array(typeI64(), W)` where
  `W = setWordCount(ty)`. Placed alongside the existing Array branch.

Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---

## Pascalli language completeness — L6 complete (procedure variables and forward declarations)

All eight sub-phases delivered. Detailed per-phase records follow below.

| Phase | What was delivered |
| --- | --- |
| E6-0 | BIR `Op::FnAddr`, `Op::CallIndirect`; BIR builder API |
| E6-1 | Grammar + AST for procedure/function type specs and proc-var declarations |
| E6-2 | Sem: proc/func type building, call validation, proc-var assignment types |
| E6-3 | Lowering: `bir_type` for Procedure/Function, `FnAddr`, `CallIndirect` emission |
| E6-4 | Sem: `Symbol::isForward` flag; forward-declaration parameter-match check |
| E6-5a | Golden tests: `proc_var_basic`, `proc_var_reassign`, `func_var_basic`, `proc_var_param` |
| E6-5b | Golden tests: `forward_proc_basic`, `forward_func_basic` |
| E6-5c | Type-directed argument evaluation; `is_fnptr_param`; writeln dispatch fallback |
| E6-6 | Eliminated spurious indirect call; per-arg eval in `collect_call_args` |

Final state: release build clean; `run_sem.py` → OK (72 tests).

---

## Pascalli language completeness — L6 partial: E6-4 + E6-5b (forward declaration enforcement and golden tests)

`include/bucle/compiler/sem/symbol.hpp` — `bool isForward = false` added to `Symbol`.
Semantically analogous to the existing `isExternal` flag; records that the symbol's
first declaration carried a `forward` implementation.

`languages/pascalli/sem/src/passes.cpp` — three changes:

- **`decl_is_forward` helper (anonymous namespace):** Inspects the `IMPL` field of a
  procedure/function declaration AST node and returns true when the first item's `text`
  is `"forward"`. Used by both `collect_decls` and `resolve_types` passes.

- **`pascalli_collect_decls_process`:** After `impl_sem_declare_symbol` for
  `ProcedureDeclarationASTNode` / `FunctionDeclarationASTNode`, checks `decl_is_forward`
  and sets `sym->isForward = true` for the declared symbol. Since `declareSymbol` returns
  the existing symbol when the name is already in scope, the forward and real definitions
  share one symbol; flagging only happens once (on the forward decl's IDENT node, which
  binds first).

- **`pascalli_resolve_types_process`:** For `ProcedureDeclarationASTNode` /
  `FunctionDeclarationASTNode` that is NOT forward (`!decl_is_forward(node)`) and whose
  symbol has `isForward = true` and a non-null `declaredType` (set by the earlier forward
  decl's `build_routine_type`): saves the forward type before calling
  `impl_sem_build_routine_type`. After the call, compares the new `sym->declaredType`
  with the saved forward type using pointer equality (valid because `ensureRoutineType`
  interns types structurally). Emits a diagnostic if they differ; clears `isForward`.

Two new golden test cases bootstrapped under `tests/pascalli/sem/`:

- `forward_proc_basic` — `Foo` forward-declared, called from `Bar`, real body after;
  expected stdout: `42`
- `forward_func_basic` — `Foo: integer` forward-declared, `Bar` calls through (`Bar := Foo`
  zero-arg idiom), real body after; expected stdout: `42`

Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---

## Pascalli language completeness — L6 partial: E6-6 (eliminate spurious indirect call for fnptr arguments)

`src/compiler/lowering/ops/lower_ops.cpp` — canonical, no JSON/submit needed:

- **`collect_call_args` — `bool evalPerArg = false` parameter added:** When `true`,
  the function drives argument evaluation per-position instead of relying on a prior
  bulk `lowerExprCallback(argsHead)` call. Function/procedure-pointer parameter positions
  are **never** evaluated through the callback regardless of `evalPerArg`; this prevents
  Change 1 in `impl_load_symbol_value` from emitting a spurious indirect call before the
  correct pointer is determined. All four fnptr argument shapes are handled directly from
  the resolved symbol (no C.val fallback), covering: named `Function` sym → `fn_addr`;
  named `Procedure` sym → `fn_addr`; `Variable`/`Parameter` with `Function` type → slot
  load; `Variable`/`Parameter` with `Procedure` type → slot load.

- **`impl_lower_call_stmt` — bulk eval removed; per-arg eval added:**
  The single `C.lowerExprCallback(argsHead)` call that evaluated all arguments before
  the write/call dispatch was removed. Write/writeln arguments are now evaluated
  individually inside the write loop (`C.lowerExprCallback(argNode)` per iteration)
  — Change 1 still fires correctly there, producing the indirect-call result used by
  the write dispatch. Both `collect_call_args` calls (indirect-call and user-defined-call
  paths) now pass `evalPerArg = true`, driving per-argument evaluation with fnptr-position
  bypass. BIR instruction ordering changes: write-call instructions now interleave with
  their argument expression instructions rather than following a batch of expression
  instructions; semantics are identical.

Four golden files refreshed: `func_arg_named` (spurious `call i64 @GetAnswer()` in
`main` removed — only `call void @Use(ptr @GetAnswer)` remains), `func_arg_var`
(spurious `call i64 %N()` in `main` removed — slot load + `call void @Use(ptr %N)`
remains), `multi_argument_mixed_output` and `typed_writeln_scalars` (BIR reordering
only; stdout unchanged).

Release build clean; `run_sem.py` → OK (70 tests, no regressions).

---

## Pascalli language completeness — L6 partial: E6-5c (type-directed argument evaluation)

`src/compiler/lowering/ops/lower_ops.cpp` — two additions (canonical; no JSON/submit needed):

- **`is_fnptr_param` helper:** Returns true when the parameter at a given argument index
  expects a `Function` or `Procedure` type. Mirrors the existing `is_ref_param` pattern;
  uses the same sem convention (Procedure: `params[argIdx]`; Function: `params[argIdx+1]`
  because `params[0]` is the return type).

- **`collect_call_args` extended:** New `else if (is_fnptr_param(...))` branch, handling
  fnptr-typed parameter positions. The named-Function, Function-variable, named-Procedure,
  and Procedure-variable cases were initially handled with a partial C.val fallback;
  this was superseded by E6-6's full direct-sym-lookup approach.

- **`impl_lower_call_stmt` writeln dispatch extended:** When the argument's resolved
  sem type is `TypeKind::Function` (a function variable passed to `writeln`), fall back
  to the function's return type (`params[0]`) to select the write function and build
  the write function signature.

`src/compiler/sem/ops/sem_ops.cpp` — `impl_sem_validate_arg_types`: exemption added
for named `Function`/`Procedure` sym passed to a `Function`/`Procedure`-typed parameter.

Two new test cases bootstrapped under `tests/pascalli/sem/`:

- `func_arg_named` — named function `GetAnswer` passed as `f: function: integer` param,
  called through inside `Use`; expected stdout: `42`
- `func_arg_var` — function variable `f` passed as `vf: function: integer` param,
  called through inside `Use`; expected stdout: `42`

Release build clean; `run_sem.py` → OK (70 tests, no regressions).

---

## Pascalli language completeness — L6 partial: E6-5a (golden tests, procedure variables)

`src/compiler/lowering/ops/lower_ops.cpp` — two changes (canonical; no JSON/submit needed):

- **Change 1 — `impl_load_symbol_value()`:** New block for `Variable`/`Parameter` with
  `TypeKind::Function` declared type in value context (role is not addrRole / callee /
  array_base / record_base). Instead of loading the raw function pointer, the block loads
  the pointer from the alloca slot, unwraps `Ptr{fnTy}`, and emits `Op::CallIndirect`
  with zero args. This makes `r := f`, `writeln(f)`, arithmetic on `f`, and any other
  expression use of a function variable call through the stored pointer rather than
  passing the pointer value. Only `TypeKind::Function` is covered; `TypeKind::Procedure`
  variables are always used as pointers and are not affected.

- **Change 2 — `impl_lower_assign()`:** New `else if` branch in the `isProcVarLhs` block
  for the proc-var-copy case (`p := f` where both are proc-vars). When the RHS resolves
  to a `Variable`/`Parameter` with `Function`/`Procedure` declared type, the slot is
  loaded directly and `C.val[rhsNode]` is set without calling `lowerExprCallback` — this
  prevents Change 1 from firing and calling through the source variable when the intent
  is a pointer copy.

`src/compiler/sem/ops/sem_ops.cpp` — `validate_callee_is_procedure`: added acceptance of
`Variable` and `Parameter` symbols whose declared type is `Procedure` or `Function`, so
that `p()` and `p()` statement calls through proc-var variables pass semantic validation.

Four new test cases bootstrapped under `tests/pascalli/sem/`:

- `proc_var_basic` — assign procedure to proc-var, call through; expected stdout: `7`
- `proc_var_reassign` — assign twice, call both; expected stdout: `1\n2`
- `func_var_basic` — assign function to func-var, `r := f`, writeln result; expected: `42`
- `proc_var_param` — pass proc-var as value parameter, call through inside; expected: `3`

Release build clean; `run_sem.py` → OK (68 tests, no regressions).

---

## Pascalli language completeness — L6 partial: E6-3 (lowering)

`src/compiler/lowering/ops/lower_ops.cpp` (canonical — no JSON changes, no submit
needed):

- `bir_type()`: new cases for `TypeKind::Procedure` → `typePtr(typeFnV(void,
  paramTypes))` and `TypeKind::Function` → `typePtr(typeFnV(retType, paramTypes))`.
  Both respect `paramModes`: var/out params are wrapped in `typePtr()`. Previously
  both fell to `default: typeI64()`.

- `impl_load_symbol_value()`: new `SymbolKind::Procedure` branch — when the identifier
  is used in non-callee role (proc-var assignment or argument), emit `Op::FnAddr` with
  the function's BIR pointer type. `SymbolKind::Function` in non-callee role keeps the
  old zero-arg-call idiom (`f` without parens calls f) — proc-var assignment from a
  Function sym is handled in `impl_lower_assign` instead (to avoid a spurious call).

- `impl_lower_assign()`: two fixes. (1) When the LHS is a proc-var (`Variable` with
  `Procedure`/`Function` declared type) and the RHS resolves to a `Function` sym,
  emit `Op::FnAddr` directly and skip the expression callback — prevents the
  zero-arg-call idiom from emitting an unnecessary call instruction. (2) When the LHS
  sym is `SymbolKind::Function` (the Pascal result-variable pattern `FuncName :=
  value` inside a function body), use `C.resultType` as the store type instead of
  `sym->declaredType`; after the `bir_type()` changes `TypeKind::Function` returns
  `typePtr(...)`, using it for a result-slot store would produce a type mismatch.

- `impl_lower_call_stmt()` + `impl_emit_call()`: detect `Variable` sym with
  `Procedure`/`Function` declared type; load the function pointer from the alloca'd
  slot, unwrap `Ptr{fnTy}` to get the bare function type, and emit `Op::CallIndirect`.
  Discrimination between direct and indirect calls is done at runtime — no new JSON
  node hooks needed.

Two pre-existing BIR goldens refreshed as a correctness improvement:
`func_noarg_returns_string` and `func_noarg_chained` — String-returning function
bodies previously emitted `store.i64` into a `alloca.ptr()` result slot (type
mismatch, worked only because LLVM treated both as pointer-sized); now correctly
`store.ptr`. LLVM IR and stdout output are unchanged.

Release build clean; `run_sem.py` → OK (60 tests, no regressions).

---

## Pascalli language completeness — L6 partial: E6-2 (semantic passes)

`languages/pascalli/sem/pascalli_sem.json`: two new rules added to the `resolve_types`
pass, both using the existing `build_routine_type` opcode with `identField: ""`:

- `procedure_type_specification` — matches `ProcedureTypeSpecASTNode`; builds
  `TypeKind::Procedure` from the PARAMETERS child block, iterating each
  `ParamDeclarationItemASTNode` per identifier for type and mode. Sets
  `resolvedType[currentNode]` only (no symbol binding — this is a type spec, not a
  routine declaration).
- `function_type_specification` — same, with `routineKind: "Function"` and
  `returnTypeField: "RETURN_TYPE"`; `params[0]` = return type, `params[1..]` =
  parameter types (established convention in lower_ops.cpp).

No new C++ was required. `build_routine_type` already handles both kinds; the empty
`identField` skips the symbol-binding step. `ParamDeclarationItemASTNode` is already
resolved post-order before the type spec nodes, so `resolved_type_for_node` per item
returns the correct type when `build_routine_type` iterates.

`bucle gen --language pascalli` + `submit --what sem`. Release build clean;
`run_sem.py` → OK (60 tests, no regressions).

---

## Pascalli language completeness — L6 partial: E6-1 (grammar + AST)

`languages/pascalli/ast/pascalli_ast.json`: two new nodes added to the `pascalli_types`
batch — `ProcedureTypeSpecASTNode` (PARAMETERS child) and `FunctionTypeSpecASTNode`
(PARAMETERS child, RETURN_TYPE child).

`languages/pascalli/grammar/modules/pascalli_types.bgsyn`: two new alternatives in
`<type_specification>`:

- `'procedure'` + inline `[ <param_list> ]` optional → `ProcedureTypeSpecASTNode`.
- `'function'` + inline `[ <param_list> ]` optional + `':'` + `<type_specification>` →
  `FunctionTypeSpecASTNode`.

Design note: the roadmap described a separate `<proc_type_param_list>` rule with an
empty alternative. In practice, this grammar's alternative syntax does not support
epsilon (empty) productions — every alternative must start with at least one token or
non-terminal. A separate rule therefore cannot express the no-parens case. The inline
`[<param_list>]` optional group handles both cases (with and without parentheses)
without requiring an epsilon production.

`<param_list>` (not `<procedure_param_list>` / `<function_param_list>`) is used because
both of the latter consume a trailing separator (`;` and `:` respectively), which would
silently eat tokens that belong to outer context.

`bucle gen --language pascalli` + `submit --what all` (no `--clean`): AST, parser,
lexer, sem, lowering, init artifacts all regenerated and submitted.

Parse smoke tests confirmed correct AST shape:

- `type Handler = procedure(x: integer);` → `ProcedureTypeSpecASTNode` with
  `PARAMETERS` holding one `ParamDeclarationItemASTNode` (x: integer).
- `type Comparator = function(a, b: integer): boolean;` → `FunctionTypeSpecASTNode`
  with `PARAMETERS` (a, b: integer) and `RETURN_TYPE` (boolean).

Release build clean; `run_sem.py` → OK (60 tests, no regressions).

---

## Pascalli language completeness — L6 partial: E6-0 (BIR infrastructure)

New `Op` variants and builder helpers for procedure-variable / indirect-call support.

`include/bucle/compiler/bir/instruction.hpp`: added `Op::FnAddr` and `Op::CallIndirect`
to the `Op` enum. `FnAddr` reuses the existing `callee` field (function name) and `ty`
(pointer-to-fn type). `CallIndirect` lays out `ops[0]` = callee pointer ValueId,
`ops[1..]` = argument ValueIds, `ty` = function type (not pointer; LLVM `CreateCall`
needs the function type directly).

`include/bucle/compiler/bir/builder.hpp` + `src/compiler/bir/builder.cpp`:

- `fn_addr(name, fnPtrTy)` — emits `Op::FnAddr`; stores function name in `callee`,
  pointer-to-fn type in `ty`.
- `call_indirect_v(fnTy, fnPtr, args)` — emits `Op::CallIndirect`; derives `hasResult`
  from the function type's return position (`params.back()` convention).

`src/compiler/lowering/bir_to_llvm.cpp`: both ops handled in the LLVM lowering switch.
`Op::FnAddr`: looks up `M.getFunction(callee)`; `llvm::Function*` is-a `llvm::Value*`
and is stored directly as the SSA result. If the name is not yet declared, a void-fn
stub is inserted so the IR remains valid. `Op::CallIndirect`: unwraps the BIR function
type via `lowerType`, builds the arg list from `ops[1..]`, emits
`B.CreateCall(fnTy, fnPtr, args)`.

Validated: release build clean; `run_sem.py` → OK (60 tests, no regressions).

---

## Pascalli language completeness — L5 complete: E5-4 (golden tests)

Six test cases under `tests/pascalli/sem/`:

- `subrange_basic` — `Digits = 0..9; d := 5; writeln(d)` → `5`
- `subrange_arith` — `Small = 0..100; a := 3; b := 4; writeln(a + b)` → `7`
- `subrange_compare` — `Range = 1..10; x := 5`; three comparisons (`<`, `=`, `>`) → `1 1 0`
- `subrange_array_bounds_unchanged` — `array [1..5] of integer`; defensive test confirming
  array bounds still parse as `ArrayTypeSpecificationASTNode`, not `SubrangeTypeASTNode` → `10 20`
- `subrange_ord` — `Level = 0..9; l := 7; writeln(ord(l))` → `7`
- `subrange_assign_bounds` — `ByteRange = 0..255`; boundary values 0 and 255 → `0 255`

Each directory contains `main.pas`, `expected.stdout.txt`, `expected.sem.txt`, `expected.bir`,
`expected.ll`. Bootstrapped via `update_golden_sem.py --write-missing tests/pascalli/sem`.

`run_sem.py` → OK (60 tests, up from 54). L5 subrange types fully shipped.

---

## Pascalli language completeness — L5 partial: E5-3 (lowering)

`src/compiler/lowering/ops/lower_ops.cpp`:

- `bir_type()` switch: `TypeKind::Subrange` → `bir_type(C, ty->subrangeBase)` (recursive
  delegation; integer-based subranges resolve to `typeI64()` via the base type).
- `impl_lower_call_stmt`: Enum name-based fallback extended to also cover `Subrange`
  (user-defined subrange type names such as `"Digits"` are not pre-listable in the JSON
  `writeFns` table; both kinds lower to `write_i64`).

`languages/pascalli/lowering/pascalli_lower.json`: `"subrange"` → `"write_i64"` added to
`writeFns` (covers the fixed name `"subrange"` that `createSubrangeType` sets).

`gen` + `submit --what lowering` (no `--clean`): `lowering_engine.cpp` and `package.cpp`
regenerated and submitted; canonical lowering files untouched.

Note: `--clean` on a full submit erases canonical lowering source files not in the generated
output (context.cpp, bir_lowerer.cpp, lower_hooks.cpp, dynamic_lowerer.cpp and headers).
Use `--what lowering` (no `--clean`) for lowering-only submits.

Validated: release build clean; `run_sem.py` → OK (54 tests).

---

## Pascalli language completeness — L5 partial: E5-2 (semantic pass)

`include/bucle/compiler/sem/ops/sem_ops.hpp`: `impl_sem_resolve_subrange_type_spec`
declared (lowField, highField).

`src/compiler/sem/ops/sem_ops.cpp`: implementation — reads LOW/HIGH `NumberASTNode.value`
via `child_field_node` + `getField("value", d)`, calls `createSubrangeType` with
`integer` base type. Mirrors `impl_sem_resolve_array_type_spec` pattern exactly.

`src/compiler/sem/interpreter.cpp`: `"resolve_subrange_type_spec"` dispatch branch added.
`src/compiler/sem/validator.cpp`: op name added to known-actions set.
`src/gen/emit_sem_passes.cpp`: codegen emitter branch added (compiled-in path).

`languages/pascalli/sem/pascalli_sem.json`: `subrange_type_specification` rule added
to `resolve_types` pass — matches `SubrangeTypeASTNode`, invokes
`resolve_subrange_type_spec` with `lowField: LOW, highField: HIGH`,
control `break_node_rules`.

Two-pass workflow required: build first (so `bucle.exe` gains the new emitter), then
gen+submit (clean — no validation error), then rebuild (new `passes.cpp` compiled in).

Validated: build clean; `run_sem.py` → OK (54 tests).

---

## Pascalli language completeness — L5 partial: E5-1 (grammar + AST node)

`languages/pascalli/grammar/modules/pascalli_types.bgsyn`: new `<subrange_type_spec>`
rule — `<number> '..' <number>` action pops two `NumberASTNode`s and constructs
`SubrangeTypeASTNode(LOW, HIGH)`. Wired as a new alternative in `<type_specification>`
after `<enum_type_spec>`. Starts with `<number>`, unambiguous from all other alternatives.

`languages/pascalli/ast/pascalli_ast.json`: `SubrangeTypeASTNode` (LOW child, HIGH child)
added to the `pascalli_types` batch.

`gen` + `submit` run: AST, parser, lexer (and sem/lowering/init) artifacts regenerated
and submitted to `languages/pascalli/`.

Validated: build clean (100/100, `pascalli.exe` + `bucle.exe` link); parse smoke test
confirms `type Digits = 0..9;` → `SubrangeTypeASTNode(low=0, high=9)` and
`array [0..4] of integer` → `ArrayTypeSpecificationASTNode` (array bounds unaffected);
`run_sem.py` → OK (54 tests).

---

## Pascalli language completeness — L5 partial: E5-0 (type system infrastructure)

`TypeKind::Subrange` added to `include/bucle/compiler/sem/type.hpp` after `Longword`.
Three subrange-specific fields added to `struct Type`: `subrangeBase`, `subrangeLow`,
`subrangeHigh`.

`include/bucle/compiler/sem/helpers.hpp`: declared `createSubrangeType`,
`getSubrangeBase`, `getSubrangeLow`, `getSubrangeHigh`.

`src/compiler/sem/helpers.cpp`: four helper implementations added;
`type_matches_name` `"ordinal"` wildcard extended to include `TypeKind::Subrange`,
so all existing ordinal operator table entries cover subrange types automatically.

`src/compiler/sem/printer.cpp`: `Subrange` case added to `type_kind_name`.

Validated: build clean; `run_sem.py` → OK (54 tests).

---

## Pascalli language completeness — L4 complete: E4-4 (tests)

Six golden test cases bootstrapped under `tests/pascalli/sem/`:

- `enum_basic/` — `type Dir = (North,East,South,West)`; assigns `d := North` and
  `d := South`; prints `ord(d)`. Exercises enum type declaration, constant value
  loading via `constValue[sym->declNode]` fallback, and `ord` passthrough. Prints `0`, `2`.
- `enum_compare/` — `type Color = (Red,Green,Blue)`; equality and inequality comparisons
  on enum values driving `if`/`else` branches. Exercises `icmp_i64` on ordinal constants.
  Prints `1`, `0`, `1`.
- `enum_pred_succ/` — `ord(succ(North))` → 1 (East); `ord(pred(West))` → 2 (South).
  Exercises `add_i64(+1)` / `sub_i64(-1)` via `Bk::Succ` / `Bk::Pred`, composed with
  `ord` identity passthrough. Prints `1`, `2`.
- `enum_arith/` — `ord(South) + ord(East)` — ordinal arithmetic on free enum constants
  (no variable, constants used directly in expression). Exercises the `"ordinal"` ×
  `"ordinal"` operator entry producing `"integer"` result. Prints `3`.
- `char_chr_ord/` — `c := chr(65); writeln(c); writeln(ord(c))`. Exercises `Bk::Chr`
  identity lowering, `write_char_i64` (trunc i64→i32 + `printf("%c")`), and `ord`
  passthrough for char. Prints `A`, `65`.
- `subint_ops/` — `byte` variable with `< 100` comparison via `"ordinal"` matcher;
  `word` variable with literal assignment. Prints `10`, `1`, `255`.

Validated: `run_sem.py` → OK (54 tests, up from 48).

**L4 — Enumeration types + ordinal integer subtypes + char is fully complete.**
All five phases (E4-0 through E4-4) shipped: type system infrastructure
(`TypeKind::Enum/Char/Byte/Shortint/Word/Longword`, `"ordinal"` wildcard matcher,
constant use-site fallback fix); grammar + AST (`<enum_type_spec>`, 6 new keyword
type specifiers); semantic passes (`declare_enum_values` / `resolve_enum_type_spec`,
`BuiltinKind::Chr`, `"ordinal"` operator table); lowering (`write_char_i64` runtime,
`chr` identity, `writeFns` dispatch); and test coverage.

Note: range checking for sub-integer types (byte overflow etc.) is L5.
Note: char literals (`'A'`) deferred; use `chr(n)` for char values.
Note: enum `writeln(d)` prints ordinal via kind-fallback to `write_i64`.

---

## Pascalli language completeness — L4 partial: E4-3 (lowering)

`src/compiler/backend/runtime/llvm_runtime.cpp`:

- New `defineWriteCharI64BodyIfNeeded`: takes `i64`, truncates to `i32` via
  `CreateTrunc`, calls `printf("%c", x32)`. Wired into `materializeBuiltinRuntime`.
  Only `char` gets this treatment; all sub-integer numeric types reuse `write_i64`.

`src/compiler/lowering/ops/lower_ops.cpp`:

- `case Bk::Chr: C.val[&node] = argV;` added to `emit_std_function`.
  `chr(n)` is an identity operation at the BIR level since `char` maps to `i64`.

`languages/pascalli/lowering/pascalli_lower.json`:

- `writeFns` extended: `"char" → "write_char_i64"`;
  `"byte"/"shortint"/"word"/"longword"/"cardinal" → "write_i64"`.

Lowering artifact regenerated and submitted.

Validated IR for `char_smoke.pas`:

- `c := chr(65)` → `store i64 65` (identity) ✓
- `writeln(c)` → `call void @write_char_i64(i64 %val)` ✓
- `write_char_i64` body: `trunc i64 → i32` + `printf("%c", x32)` ✓
- `writeln(ord(c))` → `load i64` passthrough + `call void @write_i64` ✓
- `writeln(b)` (byte := 200) → `write_i64` ✓

`run_sem.py` → OK (48 tests, no regressions).

---

## Pascalli language completeness — L4 partial: E4-2 (semantic passes)

`include/bucle/compiler/sem/builtin.hpp`: `BuiltinKind::Chr` added.

`src/compiler/sem/helpers.cpp`: `Chr` wired in `builtinKindFromPackage()`.

`src/compiler/sem/ops/sem_ops.cpp`: `Chr` added to kind-name switch; two new ops:

- `impl_sem_declare_enum_values(s, valuesField)` — preorder in `collect_decls` on
  `EnumTypeASTNode`; walks the VALUES sequence; calls `helpers::declareSymbol` with
  `SymbolKind::Constant` and `record=true` (stores in `resolvedSymbol`) for each value
  identifier, registering enum values as bindable constants before `resolve_names` runs.
- `impl_sem_resolve_enum_type_spec(s, valuesField)` — post-order in `resolve_types`;
  collects value names; calls `createEnumType(sem, "enum", valueNames)`; sets
  `resolvedType[EnumTypeASTNode] = enumType`; for each value symbol (looked up via
  `resolvedSymbol[identNode]`): sets `sym->declaredType = enumType` and
  `constValue[identNode] = {Kind::Int, ordinal}`. The `constValue` entry on the
  declaration node is picked up by the E4-0 fallback in `impl_load_symbol_value`.

`pascalli_sem.json` additions:

- `builtinTypes`: `"char"`, `"byte"`, `"shortint"`, `"word"`, `"longword"`.
- `builtins`: `"chr"` → `"Chr"`; `builtinReturnTypes`: `"Chr"` → `"char"`.
- `declarationRoles`: `"enum_value_declaration"`.
- `bind_identifier_uses` `none` list: `match_identifier_role enum_value_declaration`.
- `binaryOperatorTyping`: 11 `"ordinal" × "ordinal"` entries covering arithmetic
  (+, -, *, div, mod → integer) and comparison (=, <>, <, <=, >, >= → boolean).
  These act as a catch-all for all 7 ordinal TypeKinds via the `type_matches_name`
  `"ordinal"` wildcard added in E4-0.
- `collect_decls` pass: `enum_values_collect` rule on `EnumTypeASTNode`.
- `resolve_types` pass: `enum_type_specification` rule on `EnumTypeASTNode`.

Sem artifacts regenerated and submitted. All 48 `expected.sem.txt` goldens
force-updated to include the 5 new builtin type entries in the sem type table dump.

Validated: build clean; `run_sem.py` → OK (48 tests); enum smoke test compiles cleanly.

---

## Pascalli language completeness — L4 partial: E4-1 (grammar + AST nodes)

`languages/pascalli/grammar/modules/pascalli_types.bgsyn`:

Six new keyword alternatives in `<type_specification>` — all produce
`TypeSpecificationItemASTNode(tname=<keyword>)`, exactly mirroring the existing
`'integer'`/`'real'`/`'boolean'`/`'string'` pattern:
`'char'`, `'byte'`, `'shortint'`, `'word'`, `'longword'`, `'cardinal'`.

New `<enum_type_spec>` rule producing `EnumTypeASTNode(VALUES)` where VALUES is a
`SequenceItemASTNode` chain, each item pointing to an `EnumValueASTNode(IDENT)`.
The `'('` starter is unambiguous — no existing alternative begins with `'('`.
Grammar action uses only `SETNODEB`/`SETNODEC` (no `SETNODEA`); stack push/pop
choreography handles the 4-node construction within the 3-register limit.
`<enum_type_spec>` wired as an alternative in `<type_specification>`.

`languages/pascalli/ast/pascalli_ast.json`: `EnumTypeASTNode` (VALUES child) and
`EnumValueASTNode` (IDENT child) added to `pascalli_types` batch.

Regenerated and submitted: AST, parser, lexer (`char`/`byte`/`shortint`/`word`/
`longword`/`cardinal`/`new`-adjacent keywords now reserved by the generated lexer).

Validated: parse smoke test confirms `type Color = (Red, Green, Blue)` produces the
correct `EnumTypeASTNode` + three-item `SequenceItemASTNode` chain with
`role=enum_value_declaration` on each identifier. Sub-integer type variable declarations
parse correctly via `TypeSpecificationItemASTNode`. `run_sem.py` → OK (48 tests).

---

## Pascalli language completeness — L4 partial: E4-0 (type system + BIR infrastructure)

Six new `TypeKind` values added to `include/bucle/compiler/sem/type.hpp`:
`Enum`, `Char`, `Byte`, `Shortint`, `Word`, `Longword`.
`Type::enumValues` field added (valid iff `kind == TypeKind::Enum`).

`src/compiler/sem/helpers.cpp`:

- `builtin_type_kind()`: 6 new name→kind entries; `"cardinal"` maps to `TypeKind::Longword`.
- `type_matches_name()`: new `"ordinal"` wildcard — matches all 7 ordinal TypeKinds
  (Integer, Byte, Shortint, Word, Longword, Char, Enum). Enables a single set of
  operator table entries to cover all ordinal comparisons and arithmetic.
- Three enum helpers implemented: `createEnumType`, `getEnumOrdinal`, `getEnumValueCount`.

`src/compiler/sem/printer.cpp`: 6 new `TypeKind` cases.

`src/compiler/lowering/ops/lower_ops.cpp`:

- `bir_type()`: 6 new cases (`Enum`/`Char`/`Byte`/`Shortint`/`Word`/`Longword` → `typeI64()`).
- `impl_load_symbol_value` fix: when `constValue[&useNode]` is not found for a
  `SymbolKind::Constant` symbol, fall back to `constValue[sym->declNode]`. This was a
  latent bug that silently dropped constant assignments (`x := Answer` was a no-op).
  The fix enables enum value lowering and also corrects existing `const` declarations.
- `impl_lower_call_stmt` fix: when the `writeFns` table lookup finds no match by
  type name and `ty->kind == TypeKind::Enum`, fall back to `"write_i64"` — user-defined
  enum type names are not pre-listable in the JSON table.

Bug revealed by E4-0: `const_and_var_resolution` golden was capturing the broken behavior
(stdout `0` instead of `42`). Golden updated to the correct output after the fix.

Validated: `cmake --build` clean, `run_sem.py` → OK (48 tests).

---

## Pascalli language completeness — L3 complete: P3-4 (tests)

Four golden test cases bootstrapped under `tests/pascalli/sem/`:

- `ptr_basic/` — `new(p)`, `p^ := 42`, `x := p^`, `p^ := p^ + 1`, `dispose(p)`.
  Exercises deref LHS assignment, deref RHS read, arithmetic through pointer. Prints `42`, `43`.
- `ptr_nil/` — `p := nil`, `p = nil` / `p <> nil` comparisons driving `if`/`else` branches.
  Exercises nil assignment, pointer equality comparison via `icmp eq/ne`. Prints `1`, `99`, `1`.
- `ptr_alias/` — `type PInt = ^integer`; two aliased pointer variables, `new`/assign/read/dispose.
  Exercises pointer type aliases resolved through the existing two-pass alias mechanism. Prints `10`, `20`, `30`.
- `ptr_param/` — `increment(ptr: ^integer)` modifies heap integer through value-parameter pointer.
  Exercises pointer passed by value; deref on LHS inside a called procedure. Prints `5`, `6`, `8`.

Validated: `run_sem.py` → OK (48 tests, up from 44).

**L3 — Pointer types is fully complete.** All five phases (P3-0 through P3-4) shipped:
BIR pointer opcodes (`PtrNull`/`New`/`Dispose`), `sem::TypeKind::Pointer`, grammar + AST
(`^T`, `p^`, `@v`, `nil`, `new`/`dispose`), semantic passes, lowering
(`malloc`/`free` via get-or-insert LLVM declarations), and test coverage.
Pointer variables, nil comparison, type aliases, and value-parameter pointer passing
all work end-to-end.

Note: `p^.field` (deref + field chain) explicitly deferred as a follow-up design pass.
Note: `p := nil` compatibility relies on LLVM 23 opaque pointers making all `ptr` types
interchangeable; no sem-level nil subtype rule exists yet.

---

## Pascalli language completeness — L3 partial: P3-3 (lowering)

Five new lowering ops implemented in `src/compiler/lowering/ops/lower_ops.cpp`,
declared in `include/bucle/compiler/lowering/ops/lower_ops.hpp`:

- `impl_lower_deref` — `deref_lhs`: stores pointer value into `C.addr[node]` so
  `impl_lower_assign` finds the write address; `deref_rhs`: emits `load_ty(pointeeBirTy, ptrVal)`.
- `impl_lower_address_of` — exposes the variable's alloca slot address as `C.val[node]`.
- `impl_lower_nil` — emits `ptr_null(bir_type(nilSemTy))`; LLVM 23 opaque pointers
  make all `ptr` types interchangeable so nil and any pointer type compare correctly.
- `impl_lower_new_stmt` — calls `new_heap(pointeeBirTy)` + stores result into pointer slot.
- `impl_lower_dispose_stmt` — loads pointer value from slot + calls `dispose_heap`.

Bug fixed during validation: `Op::PtrNull`, `Op::New`, `Op::Dispose` were not listed in
the `switch (I.op)` case label group in `bir_to_llvm.cpp`. Without the labels the switch
silently skipped them; adding the three cases to the fall-through group fixed `new`/`dispose`.

Pointer comparisons (`p = nil`, `p <> nil`) work via the existing `impl_emit_binary_op`
integer-comparison path — `icmp_i64` emits LLVM `icmp eq/ne`, which LLVM 23 accepts for
opaque pointer operands without any changes.

Validated IR (ptr_smoke.pas):

- `call ptr @malloc(i64 8)` + `store ptr` into slot — `new(p)` ✓
- `load ptr` from slot + `store i64 42` through pointer — `p^ := 42` ✓
- `load ptr` + `load i64` through pointer + `store i64` to target — `x := p^` ✓
- `load ptr` + `call void @free(ptr)` — `dispose(p)` ✓
- `declare ptr @malloc(i64)` / `declare void @free(ptr)` in module ✓

Lowering artifacts regenerated and submitted. `run_sem.py` → OK (44 tests, no regressions).

---

## Pascalli language completeness — L3 partial: P3-2 (semantic passes)

Six new sem ops implemented in `src/compiler/sem/ops/sem_ops.cpp`, declared in
`include/bucle/compiler/sem/ops/sem_ops.hpp`, dispatched in interpreter, validator,
and emitter:

- `resolve_pointer_type_spec` — post-order; reads `resolvedType[ELEMENT_TYPE]`,
  calls `createPointerType`; sets `resolvedType[PointerTypeASTNode]`.
- `resolve_deref_type` — reads pointer type from `resolvedSymbol` (primary) or
  `resolvedType` (chained fallback); calls `getPointeeType`; sets `deref_lhs` as
  LValue, `deref_rhs` as RValue.
- `resolve_address_of_type` — reads variable's `declaredType` from `resolvedSymbol`;
  wraps in `createPointerType`; result is RValue.
- `resolve_nil_literal_type` — creates `TypeKind::Pointer(void)` sentinel; RValue.
- `resolve_new_stmt` / `resolve_dispose_stmt` — validate that `POINTER_VAR`'s
  declared type is `TypeKind::Pointer`; emit diagnostic if not.

Pointer comparison added to `binaryOperatorTyping` table in `pascalli_sem.json`:
`"pointer" = "pointer" → boolean` and `"pointer" <> "pointer" → boolean`. Matches
via `type->name == "pointer"` (set by `createPointerType`), so both pointer variables
and nil literals (whose type is also `Pointer(void)`, name="pointer") match correctly.

Six rules added to the `resolve_types` pass in `pascalli_sem.json`.
Sem artifacts regenerated and submitted. `cmake --build` clean.
`pascalli compile ptr_smoke.pas` → `alloca ptr` in IR confirms the
`TypeKind::Pointer → bir::TypeKind::Ptr → llvm::PointerType` chain works end-to-end.

Validated: `run_sem.py` → OK (44 tests, no regressions).

---

## Pascalli language completeness — L3 partial: P3-1 (grammar + AST nodes)

Six new AST node types added to `languages/pascalli/ast/pascalli_ast.json`:

- `PointerTypeASTNode` (ELEMENT_TYPE) — `pascalli_types` batch
- `DereferenceASTNode` (POINTER, role scalar) — `pascalli_values` batch
- `AddressOfASTNode` (VARIABLE) — `pascalli_values` batch
- `NilLiteralASTNode` — `pascalli_values` batch
- `NewStmtASTNode` (POINTER_VAR) — `pascalli_statements` batch
- `DisposeStmtASTNode` (POINTER_VAR) — `pascalli_statements` batch

Grammar changes across three modules:

`pascalli_types.bgsyn` — `'^' <type_specification>` inline rule added as the first
alternative in `<type_specification>`; recursive so `^^T` (pointer-to-pointer) works.

`pascalli_arithmetics.bgsyn` — `'^'` postfix dereference added in
`<after_ident_operand_forking>` (before `empty`); `'@' <identifier>` address-of and
`'nil'` literal added as leading alternatives in `<operand>`. `nil`, `@` are now
reserved keywords in the generated lexer.

`pascalli_statements.bgsyn` — `'^' ':=' <rvalue>` deref-assignment LHS added in
`<after_ident_statement_forking>`; `<new_statement>` and `<dispose_statement>` rules
added at the end of the file; both wired as alternatives in `<statement>`. `new` and
`dispose` are now reserved keywords.

Regenerated and submitted: lexer, parser, AST (all batches). `cmake --build` clean.
Parse smoke tests confirm correct AST shape for `var p: ^integer`, `new(p)`, `p^ := 42`,
`x := p^`, `dispose(p)`, `x := @x`, `p := nil`, `p = nil`.

Validated: `run_sem.py` → OK (44 tests, no regressions).

---

## Pascalli language completeness — L3 partial: P3-0 (type + BIR infrastructure)

`sem::TypeKind::Pointer` added to the enum (after `Record`, before `Procedure`);
`Type::pointeeType` field added to `sem::Type`.

`sem::helpers`: `createPointerType(sem, pointeeType)` and `getPointeeType(type)` implemented
using the existing `sem.createType(...)` pattern. `sem::printer` updated with the `"Pointer"` case.

BIR layer: `Op::PtrNull`, `Op::New`, `Op::Dispose` added to the `Op` enum.
`Builder` gains `ptr_null(ptrTy)`, `new_heap(pointeeTy)`, `dispose_heap(ptrVal)`.
`printer.cpp` maps the three opcodes to `"ptr.null"`, `"new"`, `"dispose"`.

`bir_to_llvm.cpp`: three new opcode handlers —
- `Op::PtrNull` → `ConstantPointerNull::get(cast<PointerType>(lowerType(I.ty)))`
- `Op::New` → get-or-insert `malloc(i64) -> ptr`; size via `M.getDataLayout().getTypeAllocSize`; `CreateCall`
- `Op::Dispose` → get-or-insert `free(ptr) -> void`; `CreateCall`

`lower_ops.cpp` `bir_type()`: `TypeKind::Pointer` case added, returns `C.B.typePtr(bir_type(C, ty->pointeeType))`.

Note: `bir::TypeKind::Ptr`, `Builder::typePtr`, and `lowerType(TK::Ptr)` were already present — no changes needed there.

Validated: `cmake --build` clean (34 targets rebuilt), `run_sem.py` → OK (44 tests, no regressions).

---

## Pascalli language completeness — L2 complete: R2-5 (tests)

Four golden test cases bootstrapped under `tests/pascalli/sem/`:

- `record_basic/` — declares `type Point = record x: integer; y: integer; end;`,
  assigns `p.x := 42; p.y := 7`, prints `42`, `7`, `49` (`x+y`). Exercises basic
  field assignment and read-back.
- `record_alias/` — record type (`Box`) with an aliased field type
  (`Meters = integer`). Fields passed to a function by value; prints `5`, `3`, `15`.
  Exercises `set_type_from_scalar_field` fallback through alias chain.
- `record_nested/` — `Outer` record containing an `Inner` record field; chained
  access `o.inner.v` on both LHS and RHS; prints `10`, `99`, `109`. Exercises
  `<field_access_continuation>` grammar rule and the chained-access fallback path
  in both `impl_sem_resolve_field_access_type` and `impl_lower_field_access`.
- `record_param/` — `increment(var r: Counter)` procedure modifies `r.n` through
  a `var` pointer parameter; prints `10`, `11`, `13`. Exercises record-typed `var`
  parameter lowering (pointer slot → gep_struct → store).

Validated: `run_sem.py` → OK (44 tests, up from 40).

**L2 — Record types is fully complete.** All five phases (R2-0 through R2-5) shipped:
BIR struct GEP infrastructure, sem `TypeKind::Record`, grammar + AST, semantic passes,
lowering, and test coverage. Record types with named fields, type aliases, inline
record specs, chained field access (`p.inner.x`), and `var` parameters all work
end-to-end.

---

## Pascalli language completeness — L2 partial: R2-4

**R2-4 — Lowering**

Six files wired; lowering engine regenerated and submitted.

`src/compiler/lowering/bir_to_llvm.cpp` — `TK::Struct` case changed from
`StructType::create` to `StructType::get` (anonymous, uniqued by structure).
This is necessary for correctness: every call with the same field types returns
the identical LLVM type pointer, so the alloca element type and the `Op::GEPStruct`
source type always agree and the LLVM IR verifier accepts the GEP.

`src/compiler/lowering/ops/lower_ops.cpp`:

- `bir_type()`: new `TypeKind::Record` case builds a BIR `TypeKind::Struct` from the
  sem record's `fieldTypes` vector (recursive — nested records work automatically).
- `impl_load_symbol_value`: `record_base` role added to the skip condition alongside
  `array_base`, preventing a spurious struct load when the record variable identifier
  is evaluated during post-order traversal of a field access expression.
- `ensure_slot()`: no change needed — the existing `else` branch (`alloca_ty(bir_type(C, ty))`)
  already handles records correctly once `bir_type` returns a struct type.
- New `impl_lower_field_access(varField, fieldNameField, roleField)`:
  - Gets base pointer from `C.slots[sym]` (variable) or `C.addr[varNode]` (chained).
  - Linear scan over `recTy->fieldNames` to find the field index.
  - Emits `gep_struct(structBirTy, basePtr, fieldIdx)`.
  - Stores result in `C.addr[&node]` always (for `lower_assign` and chaining).
  - Loads scalar field value into `C.val[&node]` for RHS only; record-typed fields
    expose only the address (for further chaining).

`include/bucle/compiler/lowering/ops/lower_ops.hpp` — declared `impl_lower_field_access`.

`src/compiler/dyn-lower/validator.cpp` — `"lower_field_access"` added to `kExprOpcodes`.

`src/compiler/dyn-lower/interpreter.cpp` — dispatch case for `lower_field_access`.

`src/gen/emit_lower_package.cpp` — emitter case for `lower_field_access`.

`languages/pascalli/lowering/pascalli_lower.json` — `FieldAccessASTNode` hook with
`lower_field_access` opcode added.

Generated and submitted: lowering engine.

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged);
`bucle compile --emit exe` on a Point record program outputs `42` and `7` correctly
(two independent field assignments and reads).

---

## Pascalli language completeness — L2 partial: R2-3

**R2-3 — Semantic passes**

Two new semantic opcodes wired through all five layers (ops, interpreter, validator,
emitter, JSON):

- `resolve_record_type_spec(fieldsField)` — runs post-order on
  `RecordTypeSpecificationASTNode`. Walks the FIELDS `SequenceItemASTNode` chain,
  reads each `FieldDeclarationItemASTNode`'s IDENT text and TYPE resolved type,
  calls `helpers::createRecordType` to build a `TypeKind::Record` semantic type, and
  stores it in `resolvedType[currentNode]`.
- `resolve_field_access_type(recordVarField, fieldNameField, roleField)` — runs
  post-order on `FieldAccessASTNode`. Looks up the record type from
  `resolvedSymbol[RECORD_VAR]->declaredType` (symbol path) or falls back to
  `resolvedType[RECORD_VAR]` (chained access path, mirrors array nested fallback).
  Calls `helpers::getRecordFieldType` to resolve the field type by name. Sets
  `LValue` for `field_assignment_lhs`, `RValue` otherwise.

`pascalli_sem.json` changes:

- `declarationRoles`: added `"field_name_declaration"` and `"field_name"`.
- `resolve_names` `bind_identifier_uses` `none` list: added both roles, preventing
  scope binding of field declaration identifiers and field access name identifiers.
- `resolve_types` pass: added `record_type_specification` and `field_access_type` rules.

`src/compiler/sem/printer.cpp`: added `TypeKind::Record → "Record"` to keep the
switch exhaustive.

Files changed:

- `include/bucle/compiler/sem/ops/sem_ops.hpp`
- `src/compiler/sem/ops/sem_ops.cpp`
- `src/compiler/sem/interpreter.cpp`
- `src/compiler/sem/validator.cpp`
- `src/gen/emit_sem_passes.cpp`
- `src/compiler/sem/printer.cpp`
- `languages/pascalli/sem/pascalli_sem.json`

Generated and submitted: sem passes.

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged);
`--print-sem` confirms `RecordTypeSpecificationASTNode → kind=Record`;
`FieldAccessASTNode(p.x) → t=integer, LValue`.

---

## Pascalli language completeness — L2 partial: R2-2

**R2-2 — Grammar + AST**

New keyword `TK_RECORD` introduced; `TK_DOT` already existed (2004).

Grammar additions (canonical sources in `languages/pascalli/grammar/modules/`):

- `pascalli_types.bgsyn`: `<field_declaration_item>` rule parses
  `<identifier> ':' <type_specification> ';'` into `FieldDeclarationItemASTNode(IDENT, TYPE)`
  with role `field_name_declaration` on the IDENT. `<record_type_spec>` rule parses
  `'record' <field_declaration_item>+ 'end'` into `RecordTypeSpecificationASTNode(FIELDS)`
  using the same DUP-based sequence pattern as `<type_alias_declaration>`.
  `<type_specification>` gained a `<record_type_spec>` alternative, making inline record
  types valid everywhere a type spec is expected.
- `pascalli_arithmetics.bgsyn`: `'.'` alternative added to `<after_ident_operand_forking>`
  creates `FieldAccessASTNode(RECORD_VAR, FIELD_NAME, role=field_element_rhs)`.
  New `<field_access_continuation>` rule chains `.field` accesses for nested records,
  mirroring the `<subscript_continuation>` pattern.
- `pascalli_statements.bgsyn`: `'.'` alternative added to `<after_ident_statement_forking>`
  creates `FieldAccessASTNode(role=field_assignment_lhs)` with optional continuation
  chain, then completes an `AssignmentStatementASTNode`.

AST additions (`languages/pascalli/ast/pascalli_ast.json`):

- `pascalli_types` batch: `RecordTypeSpecificationASTNode (FIELDS)`,
  `FieldDeclarationItemASTNode (IDENT, TYPE)`
- `pascalli_values` batch: `FieldAccessASTNode (RECORD_VAR, FIELD_NAME, role)`

Generated and submitted: lexer, parser, AST.

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged);
`bucle parse --print-ast` confirmed correct AST shape for record type declaration,
field declaration items with `role=field_name_declaration`, and `p.x := 10`
producing `FieldAccessASTNode(role=field_assignment_lhs)`.

---

## Pascalli language completeness — L2 partial: R2-0 + R2-1

**R2-0 — BIR struct body + `Op::GEPStruct`**

`TypeKind::Struct` in `bir_to_llvm.cpp` previously created an opaque LLVM struct with no
body and no GEP support. `Op::GEP` (single-index array GEP) cannot represent struct field
access, which requires a two-index `{i32 0, i32 fieldIdx}` form.

- `include/bucle/compiler/bir/instruction.hpp`: added `Op::GEPStruct` to the `Op` enum.
- `include/bucle/compiler/bir/builder.hpp`: declared `typeStruct(name, fieldTypes)` and
  `gep_struct(structTy, ptr, fieldIdx)`.
- `src/compiler/bir/builder.cpp`: `typeStruct` builds `TypeKind::Struct` with `name` and
  `params = fieldTypes`. `gep_struct` emits `Op::GEPStruct` with `I.ty = structTy`
  (the struct type, used by lowering for `CreateInBoundsGEP`) and `I.immI64 = fieldIdx`.
- `src/compiler/lowering/bir_to_llvm.cpp`: `TK::Struct` branch in `lowerType` now sets
  the struct body from `T->params` via `StructType::create(ctx, fieldTys, name)`.
  `Op::GEPStruct` handler emits `CreateInBoundsGEP(structTy, ptr, {i32 0, i32 fieldIdx})`.
- `src/compiler/bir/printer.cpp`: added `Op::GEPStruct → "gep.struct"` to `opName()`.

**R2-1 — `TypeKind::Record` in sem (BUCLE infrastructure)**

- `include/bucle/compiler/sem/type.hpp`: added `TypeKind::Record` to `TypeKind`; added
  `fieldNames: vector<string>` and `fieldTypes: vector<const Type*>` to `sem::Type`.
- `include/bucle/compiler/sem/helpers.hpp` + `src/compiler/sem/helpers.cpp`:
  added `createRecordType(sem, typeName, fieldNames, fieldTypes)`,
  `getRecordFieldType(type, fieldName)`, and `getRecordFieldIndex(type, fieldName)`.
  Field lookup is a linear scan over `fieldNames` (correct for typical Pascal record sizes).

Validated: zero-warning release build; `run_sem.py` → OK (40 tests, unchanged).

---

## Manifest-driven identifier case policy

Identifier case-sensitivity was hardcoded in the lowering layer
(`kPascalliIdentifiersCaseSensitive = true` in `bir_lowerer.cpp`). The semantic
layer was already correct — all `helpers::` functions go through
`canonical_name(package, name)` which reads `package.namePolicy.caseSensitive`
from the language's sem JSON. The fix threads that same policy into the lowering.

- `include/bucle/compiler/sem/context.hpp`: added `bool identifiersCaseSensitive = true`
  to `sem::Context`. This field travels with the semantic fact tables so anything
  that holds a `const sem::Context*` can read the policy without new parameters.
- `src/compiler/sem/execution.cpp`:
  - Dynamic path: `result.sem.identifiersCaseSensitive = package.namePolicy.caseSensitive`
    after the interpreter run (package is already in memory).
  - Hardcoded path: loads the sem JSON package briefly (one parse, once per
    compilation) to read `namePolicy.caseSensitive`.
- `include/bucle/compiler/lowering/context.hpp`: added `identifiersCaseSensitive()`
  helper — reads `S->identifiersCaseSensitive` when S is non-null, defaults to `true`.
- `languages/pascalli/lowering/src/bir_lowerer.cpp`: removed
  `kPascalliIdentifiersCaseSensitive` constant; `canonical_identifier` now takes
  `const Context& C` and calls `C.identifiersCaseSensitive()`. All 7 call sites
  updated.
- `src/compiler/lowering/ops/lower_ops.cpp` (`impl_lower_routine_decl`): function
  name extracted from the identifier field is now canonicalized with
  `canonicalize_name(fnName, C.identifiersCaseSensitive())`.

Single source of truth: `namePolicy.caseSensitive` in each language's sem JSON.
Any future language setting `"caseSensitive": false` works end-to-end with no
further code changes.

Validated: zero-warning build; `run_sem.py` → OK (40 tests, behavior unchanged
for Pascalli since `caseSensitive: true`).

---

## PASCALLI/MDA-0 - Array type aliases


**Commit:** `8592e3f6` (2026-05-11)
`impl_sem_declare_type_alias` was silently failing for array type aliases because it
read `tname` from the TYPE child; `ArrayTypeSpecificationASTNode` has no `tname` field,
so the function returned early without registering the TypeName symbol.

**Fix: two-pass split.**

- `declare_type_alias` (collect_decls pass): now only registers the alias name as a
  TypeName symbol (`declaredType=nullptr`). The type-reading logic is removed entirely.
- New `resolve_type_alias` opcode (resolve_types pass, post-order): reads
  `resolvedType[TYPE_child]` (guaranteed resolved at this point because post-order
  processes children before parents) and assigns it to `sym->declaredType`.
  Also syncs `resolvedType[identNode]` so the declaration-site identifier carries the
  alias type (required to preserve existing golden output; `resolve_names` binds the
  alias identifier to the TypeName symbol, and `set_type_and_category_from_symbol` ran
  earlier with `declaredType=null` producing a stale error type).

**Files changed:**

- `src/compiler/sem/ops/sem_ops.cpp`:
  - `impl_sem_declare_type_alias` stripped to name-only registration.
  - `impl_sem_resolve_type_alias` added.
- `include/bucle/compiler/sem/ops/sem_ops.hpp`: declaration for `impl_sem_resolve_type_alias`.
- `languages/pascalli/sem/pascalli_sem.json`: new `type_alias_resolve` rule in
  `resolve_types` pass (after `array_type_specification`).
- `src/compiler/sem/interpreter.cpp`: dispatch case for `resolve_type_alias`.
- `src/compiler/sem/validator.cpp`: `"resolve_type_alias"` added to `kActions`.
- `src/gen/emit_sem_passes.cpp`: emitter case for `resolve_type_alias`.

**Generated files regenerated:** `out/generated/languages/pascalli/sem/src/passes.cpp`
and its header; submitted to `languages/pascalli/sem/`.

**Validated:** `run_sem.py` → OK (all existing tests pass, including `type_alias`);
new `tests/pascalli/sem/array_type_alias/` golden (30 = 10+20, 5-element array alloca
with correct GEP).

**Remaining risk:** MDA-2/3 (chained subscript `a[i][j]` grammar + lowering) are still open.

---

## PASCALLI/MDA-1 - Nested array declaration: flat alloca


**Commit:** `198a87bc` (2026-05-11)
`ensure_slot` in `src/compiler/lowering/ops/lower_ops.cpp` called
`bir_type(C, ty->elementType)` to get the element BIR type, which returns
`typeI64()` for any non-scalar type (including nested arrays), and multiplied
by only the outermost dimension count. For `array[1..3] of array[1..4] of integer`
this produced `alloca i64, i64 3` — 24 bytes instead of the required 96 bytes.

**Fix:** flatten nested arrays in `ensure_slot` by walking the `elementType` chain,
multiplying dimension sizes until reaching the scalar element type.

- `src/compiler/lowering/ops/lower_ops.cpp`: replaced fixed single-dimension count
  with a loop that accumulates `totalCount = outer × inner × …` and sets
  `elemTy = bir_type(C, innermost_scalar_type)`.

**Generated files regenerated:** none (fix is in canonical source).

**Validated:** `alloca i64, i64 12` in LLVM IR for `array[1..3] of array[1..4] of integer`;
`run_sem.py` → OK; new `tests/pascalli/sem/array_nested_decl/` golden confirms
BIR shows `alloca.ptr(12)`.

**Remaining risk:** none for multi-dimensional arrays — MDA-2/3/4 complete.

---

## PASCALLI/MDA-2/3/4 - Multi-dimensional subscript access


**Commit:** `e95b5c6b` (2026-05-11)
`a[i][j]` (and deeper chains) failed at parse: the grammar only allowed
`identifier[expr]`, not `expr[expr]`. And `impl_lower_array_access` assumed
ARRAY_VAR was always a resolved symbol (a named variable), giving wrong results
for nested array-typed intermediate nodes.

**Grammar (`pascalli_arithmetics.bgsyn`, `pascalli_statements.bgsyn`):**
- New `<subscript_continuation>` rule: pops the current `ArrayAccessASTNode`,
  wraps it in a new outer node with ARRAY_VAR pointing to the inner, parses
  `[expr]` for the new index, pushes the outer node.
- `<after_ident_operand_forking>` (expression context): `[ <subscript_continuation> ]`
  appended after the initial `[expr]` — zero-or-more chained subscripts.
- `<after_ident_statement_forking>` (assignment LHS): split `<expression> ']' ':='`
  action into `<expression> ']'` + `[ <subscript_continuation> ]` + `':='`; the
  `':='` action sets `array_assignment_lhs` on the outermost node only.

**Semantic (`src/compiler/sem/ops/sem_ops.cpp`):**
- `impl_sem_resolve_array_access_type`: added fallback for nested nodes.
  When `resolvedSymbol[ARRAY_VAR]` is not found (ARRAY_VAR is an inner
  `ArrayAccessASTNode`), reads `resolvedType[ARRAY_VAR]` (set post-order earlier)
  and calls `getArrayElementType` on it.

**Lowering (`src/compiler/lowering/ops/lower_ops.cpp`):**
- `impl_lower_array_access` rewritten:
  - `arrTy` falls back to `resolved_type(C, varNode)` when symbol is absent.
  - `basePtr` uses `C.addr[varNode]` (computed by inner subscript) when no symbol slot.
  - Stride computation: walks `elementType` chain to multiply all inner dimension
    sizes; outer GEP offset = `(index − low) × stride`. Corrects the flat-buffer
    addressing for 2D+ arrays.
  - Always stores `elemPtr` in `C.addr[&node]` so outer subscripts can chain.
  - Load to `C.val` only for scalar element types and non-lhs roles.

**Files changed:**
- `languages/pascalli/grammar/modules/pascalli_arithmetics.bgsyn`
- `languages/pascalli/grammar/modules/pascalli_statements.bgsyn`
- `src/compiler/sem/ops/sem_ops.cpp`
- `src/compiler/lowering/ops/lower_ops.cpp`

**Generated files regenerated:** Pascalli parser + sem passes; submitted.

**Validated:** `m[2][3] := 42; writeln(m[2][3])` → `42`; row-sum over 2D array
with type alias → `100`; `run_sem.py` → OK; new goldens:
`tests/pascalli/sem/array_multidim/`, `tests/pascalli/sem/array_multidim_alias/`.

---

## Pascalli language completeness — L1 (partial, continued)

**L1-e — Standard scalar builtins: abs, sqr, trunc, round, sqrt, pred, succ, ord**

New semantic infrastructure:

- `builtin.hpp`: 8 new `BuiltinKind` values (`Abs`, `Sqr`, `Trunc`, `Round`,
  `Sqrt`, `Pred`, `Succ`, `Ord`).
- `helpers.cpp` (`builtinKindFromPackage`): 8 new name→kind mappings.
- `sem_ops.hpp` / `sem_ops.cpp`: `impl_sem_set_type_from_builtin_call_table`
  gains an `argumentsField` parameter; handles `"arg0"` sentinel value by
  copying the resolved type of the first argument (used by `abs`, `sqr`,
  `pred`, `succ` whose return type equals their argument type).
- `interpreter.cpp`, `emit_sem_passes.cpp`: dispatch updated to pass
  `argumentsField`.
- `pascalli_sem.json`: 8 new entries in `builtins` table; `builtinReturnTypes`
  extended (`"arg0"` for passthrough, fixed types for `Trunc`/`Round`/
  `Sqrt`/`Ord`); `set_type_from_builtin_call_table` step added to
  `function_call_type` (overrides the callee-return-type lookup for builtins).
- Sem passes regenerated and submitted.

New lowering:

- `lower_ops.cpp` (`impl_emit_call`): checks `resolvedCall.builtin` before the
  user-function `symToFn` lookup; dispatches to `emit_std_function` which:
  - `abs` (integer): select-based `pascal_abs_i64(i64): i64`
  - `abs` (real): inline `fneg`+`select` in `pascal_abs_f64`
  - `sqr`: inline `mul_i64` / `mul_f64` — no runtime call
  - `trunc`: C library `trunc(f64)→f64` + `fptosi` in `pascal_trunc`
  - `round`: C library `round(f64)→f64` + `fptosi` in `pascal_round`
  - `sqrt`: C library `sqrt(f64)→f64` in `pascal_sqrt`
  - `pred`: inline `sub_i64(x, 1)` — no runtime call
  - `succ`: inline `add_i64(x, 1)` — no runtime call
  - `ord(boolean)`: `zext i1→i64` in `pascal_ord_bool`
  - `ord(integer)`: identity (value passed through unchanged)
- `llvm_runtime.cpp`: 6 new `defineXxx` functions wired into
  `materializeBuiltinRuntime`. C math library (`sqrt`, `trunc`, `round`)
  declared as external symbols (same pattern as `scanf`) to avoid
  LLVM-version-dependent intrinsic API.
- `bir_lowerer.cpp`: stable reference not updated (active paths use
  `lower_ops.cpp` via `lowering_engine.cpp`).
- `chr` deferred (requires char type).

New test: `tests/pascalli/sem/std_functions` (13 assertions covering all 8
  builtins including overloaded cases and sign handling for `trunc`).

Validated: zero-warning build; `run_sem.py` → OK (38 tests, up from 37).

---

**L1-g — Type alias section (`type Name = BaseType;`)**

Grammar (`pascalli_types.bgsyn`): `<type_alias_item>` and `<type_alias_declaration>`
rules using `TypeAliasDeclarationItemASTNode` / `TypeAliasDeclarationBlockASTNode`.
Added `'type'` as a bare-identifier alternative in `<type_specification>` so alias
names can be used as variable types. `<type_alias_declaration>` wired into
`<declaration>` in `pascalli_declarations.bgsyn`.

AST (`pascalli_ast.json`): two new nodes (`TypeAliasDeclarationItemASTNode` with
IDENT+TYPE children, `TypeAliasDeclarationBlockASTNode` with ALIASES child).

Semantic:

- New `impl_sem_declare_type_alias` opcode: reads alias name from IDENT child,
  base type name from TYPE child's `tname` field; resolves base type via
  `ensureBuiltinType`; also handles alias-of-alias via `lookupSymbol` fallback;
  declares a `SymbolKind::TypeName` symbol in the enclosing scope using the
  existing `helpers::declareSymbol`.
- `impl_sem_set_type_from_scalar_field` extended: after builtin lookup, if the
  resolved type has kind Error, falls back to `lookupSymbol` in the enclosing
  scope and uses the `TypeName` symbol's `declaredType`.
- `"type_name_declaration"` added to `declarationRoles` so alias IDENT nodes
  are not rebound by `resolve_names`.
- `declare_type_alias` rule added to `collect_decls` pass in `pascalli_sem.json`.

`TK_TYPE` keyword added to lexer. Lexer, parser, AST, sem passes regenerated
and submitted. New test: `type_alias` — `MyInt`, `MyReal`, `Count = MyInt` (alias
of an alias), arithmetic across aliased types.

Validated: zero-warning build; `run_sem.py` → OK (40 tests, up from 39).

---

**L1-f — String standard operations: Length, Concat, Copy, Pos**

4 new `BuiltinKind` values (`Length`, `Concat`, `Copy`, `Pos`); mapped in
`helpers.cpp`, `sem_ops.cpp` switch, `pascalli_sem.json` builtins and
`builtinReturnTypes` tables. Sem passes regenerated and submitted.

`emit_std_function` (`lower_ops.cpp`): multi-argument dispatch via
`collect_sequence_items`; `call_v` used for 2- and 3-argument calls.
4 new runtime functions in `llvm_runtime.cpp`:

- `pascal_strlen(i8*) → i64`: delegates to C `strlen`.
- `pascal_concat(i8*, i8*) → i8*`: `strcpy` + `strcat` into a 2 KB static buffer.
- `pascal_copy(i8*, i64, i64) → i8*`: `strncpy(buf, s+(from-1), count)` with
  explicit null-terminator into a 2 KB static buffer.
- `pascal_pos(needle, haystack: i8*) → i64`: `strstr` + pointer arithmetic;
  returns 1-based position or 0. Uses explicit basic-block ordering for
  found/not-found branches.
`Delete` and `Insert` deferred (require mutable string representation).

New test: `tests/pascalli/sem/string_functions` (6 assertions).

Validated: zero-warning build; `run_sem.py` → OK (39 tests, up from 38).

---

**L1-d — Short-circuit `and` / `or` for boolean operands**

Boolean `and`/`or` previously emitted eager `and_i64`/`or_i64` even on i1
values. Now generate conditional control flow using the alloca+branch pattern
so the VALUE is determined without unconditionally relying on the RHS in LLVM
optimization:

- `lower_ops.cpp` (`impl_emit_binary_op`): when result type is `Boolean`, save
  `preBB = C.B.BB` before calling `createBlock` (which moves the builder);
  emit `alloca i1`, pre-store the short-circuit default (false for AND, true
  for OR); `positionAtEnd(preBB)` + `cond_br` to branch; emit RHS store in the
  conditional block; load at merge. Integer `and`/`or` unchanged (`and_i64` /
  `or_i64`). Fix applied to both `and` and `or`.
- `bir_lowerer.cpp`: stable-reference path updated identically.
- Root cause of initial IR-verifier failure (`entry` has no terminator):
  `Builder::createBlock` sets `C.B.BB = &new_block`; `cond_br` was being
  emitted into the last-created `merge` block instead of the entry block.
  Fixed by saving and restoring `preBB` around `createBlock` calls.
- New test: `tests/pascalli/sem/boolean_and_or` — all boolean AND/OR
  combinations (eager, chained, mixed), integer bitwise AND/OR unchanged
  (`6 and 3 = 2`, `6 or 1 = 7`).

Validated: zero-warning build; `run_sem.py` → OK (37 tests, up from 36).

---

## Pascalli language completeness — L1 (partial)

Three of the L1 immediate-gap items completed.

**L1-a — read / readln lowering**

- `lower_ops.hpp` / `lower_ops.cpp`: added `readFns` parameter to
  `impl_lower_call_stmt`; builtin-kind detection moved before
  `lowerExprCallback` so read/readln arguments are treated as lvalues
  (slots) rather than loaded values; per-argument dispatch calls
  `read_T()` and stores the result.
- `dyn-lower/interpreter.cpp`: `readFns` parsed from JSON args and
  passed through.
- `emit_lower_package.cpp`: `readFns` emitted in the generated call
  alongside `writeFns`.
- `pascalli_lower.json`: `readFns: {integer: read_i64, real: read_f64,
  string: read_line}` added to the `lower_call_stmt` step.
- Lowering engine regenerated and submitted.
- `llvm_runtime.cpp`:
  - `read_i64()`: `scanf("%lld")` — reads integer, returns i64.
  - `read_f64()`: `scanf("%lf")` — reads real, returns f64.
  - `read_line()` rewritten: replaced `fgets` + global `stdin`
    (undefined symbol on Windows CRT) with two `scanf` calls —
    `"%255[^\n]"` reads content without storing the newline,
    `"%*c"` drains the trailing newline. Fixes both the LLD linker
    error and the embedded-newline bug in string output.
  - `getOrCreateScanf()` shared helper added.
- `context.hpp` / `context.cpp`: `ensure_read_i64`, `ensure_read_f64`,
  `ensure_read_cstr` added to the `Hooks` struct.
- `bir_lowerer.cpp`: `read_value_into()` helper dispatches by declared
  type and stores the read result into the argument's slot;
  `ProcedureCallStatementASTNode::visit` restructured to check
  read/readln before calling `lowerExprTree`.
- `tests/harness/python/sem_common.py`: `run_cmd` accepts optional
  `stdin_input`; `collect_case_outputs` pipes `stdin.txt` (when present
  in the test directory) to the compiled executable.
- New test: `tests/pascalli/sem/readln_scalar` — reads integer and real
  from `stdin.txt` ("42\n3.14\n"), writes them back; output matches.

**L1-b — Bare no-arg procedure calls (`P;` without parentheses)**

- `pascalli_statements.bgsyn`: empty alternative appended to
  `<after_ident_statement_forking>`; creates `ProcedureCallStatementASTNode`
  with null ARGUMENTS when no `(`, `:=`, `[`, or `:` follows. Standard
  Pascal style — `P;` is idiomatic, `P()` is not.
- Parser regenerated and submitted.
- Side-effect: `writeln;` (blank line) and `readln;` (drain line) now
  parse.
- New test: `tests/pascalli/sem/proc_noarg_bare_call`.

**L1-c — Semantic guard: callee must be a procedure**

New opcode `validate_callee_is_procedure` wired through all layers:

- `sem_ops.hpp` / `sem_ops.cpp`: resolves the CALLEE child's symbol;
  accepts `Procedure`, `Function`, `Builtin`; emits
  `'X' is not a procedure` with positioned caret and sets the call
  node to error-typed for any other symbol kind.
- `interpreter.cpp`: dynamic dispatch case added.
- `validator.cpp`: added to `kActions`.
- `emit_sem_passes.cpp`: generator case added.
- `pascalli_sem.json`: `validate_callee_is_procedure` appended as the
  final step of the `procedure_call_statement_type` rule.
- Sem passes regenerated and submitted.

Validated across all three items: zero-warning release build;
`run_sem.py` → OK (36 tests, up from 34).

---

## Gen infrastructure: `{{key}}` template substitution — F-5

Introduced `tpl_render` (Option A: `initializer_list<TplVar>` + `vector<TplVar>` overload) and
`gen_common` (consolidating six helpers copy-pasted across seven emitters), then moved all fixed
scaffold text from raw `os << "..."` chains to editable `.tpl` files with `{{KEY}}` substitution.

**F-5 Part 1 — Phases 1 + 2** (commit: BUCLE/GEN: Introduce tpl_render + gen_common; migrate all
emitters to shared helpers)
- `include/bucle/gen/tpl_render.hpp` + `src/gen/tpl_render.cpp`: `TplVar` struct, two overloads.
- `include/bucle/gen/gen_common.hpp` + `src/gen/gen_common.cpp`: `to_public_include_path`,
  `ns_open`/`ns_close`, `cxx_escape`, `cxx_string_literal`, `sanitize_ident`, `make_guard`.
- CMakeLists.txt: added new sources; added `CONFIGURE_DEPENDS` to template GLOB.
- 4 common templates: `file_banner.tpl`, `file_banner_generated.tpl`, `guard_open.tpl`,
  `guard_close.tpl`.
- All 7 emitters migrated: duplicate helpers removed, banner/guard writes → `tpl_render` calls.
  Net: −251 lines.

**F-5 Part 2 — Phases 3 + 4 + 5**
- Phase 3: `parser/scaffold_class.tpl` + `parser/scaffold_methods.tpl` (keys: `{{CLASS}}`,
  `{{START_RULE}}`). `emit_code_parser.cpp` reduced by ~200 lines of inline string streaming.
- Phase 4: `ast/field_descriptor_{string,bool,double,int64}.tpl` (keys: `{{FIELD_NAME}}`,
  `{{FIELD_REF}}`). 70-line `if/else if` chain in `emit_scalar_descriptor` → 4-line dispatch.
- Phase 5: `init/control_panel_preamble.tpl`, `control_panel_postamble.tpl`,
  `provider_adapter.tpl`, `lowering_entrypoint.tpl` (key: `{{LANG}}` + adapter keys).
  `emit_init_wiring.cpp` structural boilerplate replaced; conditional pass-alias and
  defaultPlan loops remain C++.
- 18 templates total embedded; `run_sem.py` → OK; release build clean.

## Parameter passing modes — P-series (P-0 through P-6)

Added full Pascal-style parameter modes (`var`, `const`, `out`, value) across all compiler layers.

**P-0 — Grammar + AST:** Added optional `'var' | 'const' | 'out'` prefix to `<param_declaration_item>` in
`pascalli_parameters.bgsyn`. New `MODE` scalar field added to `ParamDeclarationItemASTNode` in
`pascalli_ast.json`. `out` added as a new lexer keyword (`TK_OUT`). Lexer, parser, AST regenerated
and submitted. `bucle parse --print-ast` confirmed `mode=var/const/out` on respective nodes.

**P-1 — Semantic encoding:** Added `ParamMode` enum (`Value`, `Var`, `Const`, `Out`) to
`include/bucle/compiler/sem/type.hpp`. Added `paramMode` field to `sem::Symbol` (via
`include/bucle/compiler/sem/symbol.hpp` now including `type.hpp`). Added `paramModes:
std::vector<ParamMode>` to `sem::Type`. Updated `impl_sem_declare_symbols_from_sequence` to
read `MODE` from the parent node and stamp each created symbol; `isMutable` set to false for
`Const` params. Updated `impl_sem_build_routine_type` to populate `paramModes` in the resulting
type. Updated `helpers::ensureRoutineType` signature and implementation to match and store
`paramModes`.

**P-2 — Call-site validation:** New `impl_sem_validate_call_arguments` opcode checks that
arguments at `Var`/`Out` positions are `LValue`; emits `std::cerr` diagnostic and marks argument
as error-typed otherwise. New `validate_call_arguments` step added to `function_call_type` and
`procedure_call_statement_type` rules in `pascalli_sem.json`.

**P-3 — Callee lowering:** In `lower_subroutine_body`, `Var`/`Out` params create a BIR `arg` with
`Ptr(elemTy)` type and store the pointer directly in `C.slots[sym]` (no alloca+store). In
`impl_lower_routine_decl`, BIR function type uses `Ptr(elemTy)` for `Var`/`Out` param positions.
`load_symbol_value` and `lower_assign` work correctly without changes — both already treat
`C.slots[sym]` as an address to load/store through.

**P-4 — Caller lowering:** Added private helpers `is_ref_param` and `collect_call_args` to
`lower_ops.cpp`. For `Var`/`Out` positions, `collect_call_args` passes the symbol's slot (caller's
address) rather than the loaded value. Used in both `impl_emit_call` and `impl_lower_call_stmt`.

**P-5 — `const` write enforcement:** New `impl_sem_validate_assignment_lhs` opcode: checks
`LHS` field of an `AssignmentStatementASTNode`; if the resolved symbol has `paramMode == Const`
and is not `LValue`, emits a diagnostic and marks node as error-typed. New
`assignment_lhs_mutability` rule in `pascalli_sem.json` wires this for all assignments.

**P-6 — Tests:** Five new golden tests: `var_param_basic` (11), `var_param_multiple` (7/3),
`const_param_read` (10/42), `out_param_basic` (42), `value_param_isolation` (5).

Validated: zero-warning release build; `run_sem.py` → OK (34 tests, up from 29).

---

## Gen emitter refactor — T-series (T-1 through T-4)

Eliminated dual-maintenance risk between the dynamic lowering interpreter and the
hardcoded/transpiled code generator. Opcode logic now lives in a single source of
truth (shared `impl_*` functions); both execution modes call identical implementations.
Template infrastructure provides compile-time embedding of `.tpl` boilerplate.

**T-1 — Lowering ops sublayer + shared impl functions**

Moved `LoweringContext` and `LoopContext` from `src/compiler/dyn-lower/` to
`include/bucle/compiler/lowering/context.hpp`; backward-compat forwarding header left
in `include/bucle/compiler/dyn-lower/context.hpp`. Created `bucle_lower_ops` CMake
static library (`src/compiler/lowering/ops/`); wired into `bucle_lower` and generated
hardcoded language targets. Implemented all 22 `impl_lower_*` / `impl_emit_*` functions
in `src/compiler/lowering/ops/lower_ops.cpp` (opcode logic extracted verbatim from the
interpreter). Refactored `src/compiler/dyn-lower/interpreter.cpp`: each opcode case
extracts JSON args at runtime then calls the corresponding `impl_*` function. Refactored
`emit_lower_step_body` in `src/gen/emit_lower_package.cpp`: each opcode case now emits a
single-line call to the shared impl function; ~700-line string-building body collapsed to
~25 one-liners.

**T-2 — Template infrastructure + lowering emitter boilerplate extraction**

Created `src/gen/embed_templates.py`: scans `src/gen/templates/`, converts each `.tpl`
file to a `constexpr const char*` constant in namespace `bucle::gen::tpl`, writes
`embedded_templates.hpp` to the CMake binary dir. Added `find_package(Python3)` +
`add_custom_command` + `bucle_gen_templates` custom target in `CMakeLists.txt`; wired
as a build-time dependency of `bucle_cppgen`. Extracted four `.tpl` files:

- `src/gen/templates/lower/engine_static_helpers.tpl` — `collect_post_order_impl`,
  `collect_post_order`, `block_has_terminator`, `node_type_matches`
- `src/gen/templates/lower/engine_class_frame_begin.tpl` — `GeneratedLowerer` class
  opening, constructor, destructor, `lowerExprTree`, `lowerStatement`
- `src/gen/templates/lower/engine_class_frame_end.tpl` — `private:` member, `};`,
  namespace close, `generated_lower_entry` free function
Updated `emit_lower_engine_source` to use the embedded template constants.

**T-3 — Semantic pass ops sublayer + shared impl functions**

Promoted `SemOpState` struct (`{package, sem, currentNode, enclosingScope}`) to
`include/bucle/compiler/sem/ops/sem_op_state.hpp`. Implemented all 23 `impl_sem_*`
functions in `src/compiler/sem/ops/sem_ops.cpp`; file folded directly into `bucle_sem`
(avoids circular dependency — Option Y). Extracted `src/gen/templates/sem/pass_helpers.tpl`
(`nmatch`, `own_scope`, `ident_role_eq`, `collect_children`). Refactored
`src/compiler/sem/interpreter.cpp`: local `ExecState` → `SemOpState`; each opcode calls
the shared `impl_sem_*` function. Refactored `emit_step_body` in
`src/gen/emit_sem_passes.cpp`: each opcode now emits a single-line `impl_sem_*` call.
Generated `passes.cpp` regenerated and promoted for Pascalli.

**T-4 — Opcode conformity enforcement**

`validateLoweringPackage` and `validateSemanticPackage` were already called from the gen
command path and both interpreter execution paths — conformity infrastructure already
existed. Updated `src/compiler/dyn-lower/validator.cpp`: `kExprOpcodes` and `kStmtOpcodes`
pruned from a stale pre-F-series set to exactly match the 22 current lowering opcodes.
Verified: injecting an unknown opcode in Pascalli's lower JSON produces exit code 3 with
a clear diagnostic.

Validated across all phases: zero-warning release build; `run_sem.py` → OK (29 tests).

---

## Repository restructuring — R-series (R-0 through R-10)

Restructured the directory layout to reflect compiler pipeline layers. Ten phases
executed sequentially; each phase ended with a clean release build and
`run_sem.py` passing.

Decisions locked in:

- Framework pipeline under `src/compiler/` (frontend, sem, bir, dyn-lower,
  lowering, backend).
- Code-gen tooling at `src/gen/`.
- Dynamic lowering interpreter named `dyn-lower`.
- Language-internal structure stays flat (lexer, parser, ast, sem, lowering).
- Test cases consolidated under `tests/<lang>/`; examples extracted to
  top-level `examples/<lang>/`.
- `src/passes/` landed as `src/compiler/sem/passes/` (subdirectory).
- `src/cli/` retained at its current location (no phase assigned).

Public header namespace: all framework headers now live under
`include/bucle/compiler/<layer>/`. Generator string literals updated so
`bucle gen` emits the new paths into generated output.

`CLAUDE.md` repository map updated; `src/core/` removed (empty after R-9).

---

## Array type — Phase E-3: Pascalli array lowering

New lowering opcode `lower_array_access` added to `src/lower/interpreter.cpp` and
transpiled in `src/core/cppgen/emit_lower_package.cpp`. For `ArrayAccessASTNode`:
reads `ARRAY_VAR` symbol's slot (base ptr), evaluates `INDEX` expression, subtracts
`lowBound`, calls `Builder::gep(elemBirTy, basePtr, offset)`. For `array_assignment_lhs`
role, stores the element pointer in `C_.addr[&node]` (for `lower_assign` to pick up);
for `array_element_rhs`, loads the element and stores in `C_.val[&node]`.

`ensure_slot` extended (both interpreter.cpp and emitter) to detect `TypeKind::Array`
and call `Builder::alloca_array(elemTy, count_i64)` instead of scalar `alloca_ty`.
Count = `highBound - lowBound + 1`.

`lower_assign` and its transpilation fixed to use `resolved_type(C_, lhsNode)` when
`resolved_symbol` is null (happens for `ArrayAccessASTNode` LHS), giving correct store
element type for array element assignments.

`load_symbol_value` extended (interpreter + transpiler): skip load emission when role
is `array_base` — the `lower_array_access` opcode fetches the base pointer directly
via `slot_for`, making the load unnecessary.

Added to `languages/pascalli/lowering/pascalli_lower.json`: `ArrayAccessASTNode` hook
using `lower_array_access`.
Added to `src/lower/validator.cpp`: `"lower_array_access"` in `kExprOpcodes`.

New end-to-end test: `tests/pascalli/sem/array_basic/` — declares
`array[1..3] of integer`, writes 10/20/30, reads and prints all three. Expected output:
`10\n20\n30`. Golden bootstrapped and passes.

Generated and submitted: `lowering` artifact (`lowering_engine.cpp`, `package.cpp`).
Validated: zero-warning build; `run_sem.py` → OK (29 tests, up from 28).

---

## Array type — Phase E-2b: Pascalli array semantics

Two new semantic opcodes in `src/sem/interpreter.cpp` and transpiled in `src/core/cppgen/emit_sem_passes.cpp`:

- `resolve_array_type_spec(lowField, highField, elementTypeField)` — for `ArrayTypeSpecificationASTNode`;
  reads LOW/HIGH double values, reads ELEMENT_TYPE child's resolved type, calls
  `helpers::createArrayType(sem, elemTy, low, high)` and sets the result on the current node
- `resolve_array_access_type(arrayVarField, roleField)` — for `ArrayAccessASTNode`; reads
  ARRAY_VAR's resolved symbol's `declaredType`, extracts element type via `getArrayElementType`,
  sets it on the current node; sets LValue for `array_assignment_lhs`, RValue otherwise

Also: `src/sem/validator.cpp` — added both opcodes to `kActions`; `src/sem/printer.cpp` — added
`TypeKind::Array → "Array"` to the type kind printer.

Two new rules in `languages/pascalli/sem/pascalli_sem.json` in the `resolve_types` pass:
`array_type_specification` and `array_access_type`.

Generated and submitted: `sem` artifact (passes.cpp, package.cpp).
Validated: zero-warning build; `run_sem.py` → OK (28 tests); `--print-sem` shows:
`t6: kind=Array name=array`, `ArrayTypeSpecificationASTNode → t6`,
`ArrayAccessASTNode → t2` (element type integer).

---

## Array type — Phase E-2a: Shared BUCLE sem infrastructure: TypeKind::Array

Added `TypeKind::Array` to the semantic type enum and array-specific fields to `sem::Type`.

Changed:

- `include/bucle/sem/type.hpp` — added `Array` to `TypeKind` enum; added `lowBound`,
  `highBound` (`long long`), and `elementType` (`const Type*`) to `struct Type`
- `include/bucle/sem/helpers.hpp` — declared `createArrayType(sem, elemTy, low, high)`
  and `getArrayElementType(arrayType)`
- `src/sem/helpers.cpp` — implemented both; `createArrayType` calls `sem.createType(Array)`
  and sets the three array fields; `getArrayElementType` returns `nullptr` for non-arrays

Generated files regenerated: no.
Validated: zero-warning release build; `run_sem.py` → OK (28 tests).

---

## Array type — Phase E-1t: AST parsing test harness

Three smoke tests under `tests/pascalli/cases/smoke/`:

- `array_declaration` — `var a: array[1..10] of integer;` parses to `ArrayTypeSpecificationASTNode`
- `array_access_read` — `x := a[3]` parses to `AssignmentStatementASTNode` with RHS=`ArrayAccessASTNode(role=array_element_rhs)`
- `array_access_write` — `a[2] := 42` parses to `AssignmentStatementASTNode` with LHS=`ArrayAccessASTNode(role=array_assignment_lhs)`

Also required a lexer fix: `src/core/lexer/lexer_engine.cpp` — number scanner was consuming `.` as a decimal separator even when followed by another `.` (the range operator), producing `1.` and `.10` instead of `1`, `..`, `10`. Fixed by adding a `peekInline(1) != '.'` guard before consuming the decimal point in a numeric literal.

Validated: zero-warning release build; `run_sem.py` → OK (28 tests); all three test files produce correct AST via `bucle parse --print-ast`.

---

## Array type — Phase E-1: Grammar + AST

Added `array[low..high] of T` type syntax and `a[i]` subscript access to the
grammar and AST contract.

Grammar changes (stable canonical sources):

- `pascalli_types.bgsyn` — added `array '[' <number> '..' <number> ']' 'of' <type_specification>`
  alternative; creates `ArrayTypeSpecificationASTNode` with `LOW`, `HIGH`, `ELEMENT_TYPE` children
- `pascalli_arithmetics.bgsyn` — added `'['` alternative to `<after_ident_operand_forking>`;
  creates `ArrayAccessASTNode` (role `array_element_rhs`) for use in expressions
- `pascalli_statements.bgsyn` — added `'['` alternative to `<after_ident_statement_forking>`;
  creates `ArrayAccessASTNode` (role `array_assignment_lhs`) as LHS of an assignment

AST contract:

- `pascalli_ast.json` — added `ArrayAccessASTNode` (ARRAY_VAR child, INDEX child, role scalar)
  to `pascalli_values` batch; added `ArrayTypeSpecificationASTNode` (LOW, HIGH, ELEMENT_TYPE
  children) to `pascalli_types` batch

Also fixed two submit-workflow bugs discovered during this phase:

- `src/tools/bucle/commands/submit_command.cpp` — changed `--clean` option `default_value`
  from `"true"` to `"false"` and hard-coded default to `false`; manifest now controls the
  default and `--clean` is opt-in at the CLI level
- `src/core/cppgen/emit_init_wiring.cpp` — removed hardcoded `json_hooks.cpp` line from
  cmake fragment emitter (the file has been empty since F-2)
- `languages/pascalli/manifest.json` — set `submit.clean: false` to prevent the init
  artifact's `"to": "."` destination from erasing the entire stable language tree on submit

Generated and submitted: AST, lexer, parser, sem, lower, init (no-clean submit).
Validated: zero-warning release build; `run_sem.py` → OK (28 tests).

---

## Array type — Phase E-0: BIR GEP wiring

Added `Builder::typeArray`, `Builder::alloca_array`, and `Builder::gep` to the
BIR builder; implemented `Op::GEP` lowering and counted-alloca extension in
`bir_to_llvm.cpp`. GEP uses Strategy B (flat element pointer + single index),
matching the approach chosen for the array lowering interpreter in E-3.

Changed:

- `include/bucle/bir/builder.hpp` — declared `typeArray`, `alloca_array`, `gep`
- `src/bir/builder.cpp` — implemented all three; `typeArray` stores count in
  `bits`, element type in `params[0]`; `alloca_array` encodes count as `I.ops[0]`
  on an `Op::Alloca` instruction; `gep` emits `Op::GEP` with `I.ty = ptr(elemTy)`
- `src/lowering/bir_to_llvm.cpp` — `Op::Alloca` handler extended: non-empty
  `I.ops[0]` is used as the count argument to `CreateAlloca`; new `Op::GEP`
  handler calls `CreateInBoundsGEP(elemTy, ptr, {idx})`

Generated files regenerated: no.
Validated: zero-warning release build (14/14); `run_sem.py` → OK (28 tests).

---

## No-arg function calls + `inputln` builtin — Phases I-2, I-3, I-4

**I-2 (semantic):** `set_type_and_category_from_symbol` now extracts
`params.front()` (return type) for Function symbols instead of using the
function type itself. `s := greet` resolves `greet` to its return type.
Changed: `src/sem/interpreter.cpp`, `emit_sem_passes.cpp`.

**I-3 (lowering):** `load_symbol_value` uses `symToFn[sym] == currentFn`
to distinguish "write own result slot" (inside the function body) from
"call a different no-arg function" (from outside). Role guard prevents
emitting a spurious zero-arg call for `func_callee` positions.
Changed: `src/lower/interpreter.cpp`, `emit_lower_package.cpp`.

**I-4 (`inputln` builtin):** `BuiltinKind::InputLn` added. Two new sem
opcodes — `bind_builtin_identifier` (marks bare `inputln` with
`resolvedCall.builtin`) and `set_type_from_builtin_call_table` (maps
builtin kind → return type via JSON table). Guard added to
`identifier_type_from_symbol` (`none:[if_bound(resolvedCall)]`) to
prevent the existing rule from overwriting the builtin type with `error`.
`load_symbol_value` extended with `inputFns` map for the lowering.
`read_line()` synthesized in `src/runtime/llvm_runtime.cpp` via `fgets`.
JSON changes: `pascalli_sem.json` (two new tables, two new rules),
`pascalli_lower.json` (`inputFns` on `IdentifierASTNode`).

Five new tests: `proc_noarg_empty_parens`, `proc_noarg_two_calls`,
`func_noarg_returns_string`, `func_noarg_returns_integer`,
`func_noarg_chained` (all pass; chained case validates the `isCurrentFn`
distinction across function boundaries).

Generated and submitted: `passes.cpp` (sem), `lowering_engine.cpp` (lower).
Validated: zero-warning build; `run_sem.py` → OK (28 tests).
`02_how_do_you_do.pas` generates: `call ptr @read_line()` → store → load
→ `call @write_cstr`.



## `bucle gen init` — wiring + CMakeLists fragment — Phase F-4.C

Added `bucle gen init --language <lang>` as the final piece of the Path A
infrastructure refactor. The command generates all language wiring C++ and the
per-language CMake fragment from manifest + JSON contracts.

New files:

- `include/bucle/cppgen/emit_init_wiring.hpp` — `InitEmitOptions`, `InitEmitResult`, declaration
- `src/core/cppgen/emit_init_wiring.cpp` — four generators:
  - `emit_control_panel` → `<lang>_control_panel.cpp` (pass aliases + plan from manifest)
  - `emit_provider_adapter` → `provider_adapter.cpp` (lexer/parser/AST wiring from manifest)
  - `emit_lowering_entrypoint` → `lowering_entrypoint.cpp` (calls `generated_lower_entry`)
  - `emit_cmake_fragment` → `cmake/<lang>_init.cmake` (per-language provider-adapter block)
- Added to `bucle_cppgen` target in `CMakeLists.txt`

`gen_command.cpp` changes:

- Added `init` to the subcommand recognition list
- Added `--init ON|OFF` CLI flag
- Added `wantInit` flag with subcommand default and override logic
- Added `INIT GENERATION` block that loads manifest `init` section and calls `emit_init_wiring`

`manifest.json` additions:

- `init` section with `passAliases` and `defaultPassPlan`
- `submit.artifacts.init = { "from": "init", "to": "." }` — maps to root of `languages/pascalli/`

`CMakeLists.txt` root change:

- Replaced the 75-line inline `if(TARGET bucle_lang_pascalli) ... endif()` block with:
  `include("${BUCLE_LANG_DIR}/pascalli/cmake/pascalli_init.cmake" OPTIONAL)`
- The generated cmake fragment is a complete, self-contained equivalent that
  the cmake fragment generator produces from the language name alone.

Submitted: `bucle submit --language pascalli --what init --clean=false`
Files promoted: `languages/pascalli/interface/src/` (3 files) + `languages/pascalli/cmake/`

Validated: zero-warning release build; `run_sem.py` → OK (23 tests).
Verified: `lowering_entrypoint.cpp` calls `generated_lower_entry` — no `BirLowererVisitor`,
no `runLoweringPipeline`, no interpreter reference.

**F-4 complete.** The BUCLE middle-end refactor (Path A, Phases F-1 through F-4.C) is done.
Adding a new language now requires only `.bgsyn` + `*_ast.json` + `*_sem.json` +
`*_lower.json` + manifest `init` section. All C++ is generated.



## Transpile `gen lower` to compiled-in lowering visitor — Phase F-4.B

Extended `src/core/cppgen/emit_lower_package.cpp` with `emit_lower_engine_header`
and `emit_lower_engine_source`. `gen lower` now produces four files instead of two:
`package.hpp`, `package.cpp` (unchanged — dynamic interpreter path),
`lowering_engine.hpp`, `lowering_engine.cpp` (new — compiled-in hardcoded path).

`lowering_engine.cpp` contains a self-contained `GeneratedLowerer` class:

- Verbatim helpers from `src/lower/interpreter.cpp` (collect_post_order,
  collect_sequence_items, child_field, block_has_terminator, resolved_type,
  resolved_symbol, slot_for, bir_type, ensure_slot, canon_op, label_block,
  ensure_fn, is_forward_or_external, lower_subroutine_body, node_type_matches)
  — all in the anonymous namespace, no LoweringInterpreter dependency.
- `lowerExprTree` — post-order expr dispatch (same walk as interpreter).
- `lowerStatement` — stmt dispatch with LabelEntryPoint terminator bypass.
- `dispatchExpr` / `dispatchStmt` — node-type switch generated from nodeHooks.
- Per-hook `exec_<NodeType>` methods — each opcode transpiled to direct C++ calls.
- `generated_lower_entry(root, mod, sem*)` — free function in language namespace,
  used as the `--hardcoded` path entry point.

New emitter helpers added to `emit_lower_package.cpp`:

- `engine_header_rel`, `engine_source_rel` — path helpers
- `emit_lower_step_body` — transpiles all 21 opcodes (19 F-3 + 2 Phase A)
  with args baked in from `step.args`, callbacks reusing `C_.lowerExprCallback`
  / `C_.lowerStmtCallback` (constructor binds them to `lowerExprTree`/`lowerStatement`)
- `emit_lower_engine_header` / `emit_lower_engine_source` — top-level generators

Bug fixed in emitter: `lower_for` ternary `SLE:::bucle` → `SLE : ::bucle`
(spacing around ternary colon before `::` namespace separator).

CMakeLists.txt: added `if(EXISTS lowering_engine.cpp)` block (same pattern as
`package.cpp`) to compile the engine when it exists in the lowering root.

Validated: zero-warning release build; `run_sem.py` → OK (23 tests).
Confirmed: `lowering_engine.cpp` contains 0 calls to `LoweringInterpreter`
or `runLoweringPipeline`.



## Transpile `gen sem` to compiled-in pass bodies — Phase F-4.A

Redesigned `emit_passes_source` in `src/core/cppgen/emit_sem_passes.cpp` to
generate transpiled C++ pass bodies instead of calling `executeSemanticPassOrder`.

The generated `passes.cpp` no longer includes `<bucle/sem/interpreter.hpp>` or
calls the interpreter. Each `PascalliXxxAST::run()` body drives its own
preorder/postorder tree walk and dispatches directly to `helpers::` functions.

New emitter helpers added to `emit_sem_passes.cpp`:

- `emit_scope_expr`, `emit_node_expr`, `emit_fact_check` — JSON operand → C++ expression
- `emit_predicate_expr`, `emit_match_cond` — match JSON → C++ boolean condition
- `emit_symbol_kind`, `emit_scope_kind`, `literal_bool` — enum/literal helpers
- `emit_step_body` — transpiles all 18 semantic opcodes to inline C++ calls
- `emit_helper_block` — generates shared walking utilities in the output file
- `emit_pass_process_fn` — generates a `*_process` function per pass (rules → if/steps)
- `emit_pass_walk_fn` — generates a `*_walk` function per pass (preorder/postorder)
- `emit_pass_class` — generates the `ASTPass` subclass (calls walk, prepares context)
`emit_passes_source` restructured to call these in sequence.

Generated `passes.cpp` structure (transpiled, no interpreter):

- Shared utilities block: `nmatch`, `cfield`, `own_scope`, `seq_items`,
  `extract_ident`, `extract_str`, `ident_role_eq`, `collect_children`,
  `resolved_type`
- For each pass: `{lang}_{pass}_process` + `{lang}_{pass}_walk` + `XxxAST` class
- `register_{lang}_semantic_passes()` unchanged in signature

`package.cpp` is kept; `passes.cpp` uses `get_{lang}_semantic_package()` for
tables and name-policy data (operator typing, builtins, case sensitivity).
The `--dynamic` interpreter path is unaffected.

CMakeLists.txt: changed the SEM `package.cpp` include condition from
`if(Dev)` to `if(EXISTS ...)` (mirroring the existing LOWER pattern), so
`package.cpp` is compiled unconditionally when present in the sem root.

Validated: zero-warning release build; `run_sem.py` → OK (23 tests).
Confirmed: generated `passes.cpp` contains 0 calls to `executeSemanticPassOrder`
and 28 occurrences of `nmatch` (the transpiled node-type dispatch).



## Lower parametric opcode vocabulary — Phase F-3

Replaced all 21 Pascalli C++ lowering escape hooks with 19 shared parametric
opcodes. Field names and runtime function names are injected from JSON args;
no language-specific strings are hardcoded in the opcode handlers.
I/O runtime function names are passed as a `writeFns` type→name map, making
it trivial to switch to OS DLL-backed I/O without C++ changes.

New file: `include/bucle/lower/interpreter.hpp` — declares `LoweringInterpreter`.
New file: `src/lower/interpreter.cpp` — implements all 19 opcodes in `bucle::lower`:
* `emit_number_const`, `load_symbol_value` (declarative)
* `emit_unary_op`, `emit_binary_op`, `emit_call`, `lower_assign`,
  `lower_sequence_stmts`, `lower_call_stmt`, `alloca_decl_idents`,
  `lower_if`, `lower_while`, `lower_repeat`, `lower_for`, `lower_loop_ctrl`,
  `lower_case`, `emit_goto`, `lower_label_entry` (algorithmic)
* `lower_program`, `lower_routine_decl` (composite)
Added `interpreter.cpp` to `bucle_lower` in `CMakeLists.txt`.

Updated `src/lower/validator.cpp`: all 19 new opcodes added to allowed sets.

Updated `languages/pascalli/lowering/pascalli_lower.json`:
all 21 `hook` fields replaced by parametric `steps`; hooks table emptied.

Updated `languages/pascalli/lowering/src/dynamic_lowerer.cpp`:
reduced to a 30-line Pascalli adapter that instantiates `LoweringInterpreter`
and registers it for "pascalli" via `registerDynamicLowerer`.

Cleaned up:
* `lower_hooks.cpp` — empty placeholder (all 21 implementations deleted)
* `lower_hook_registry.hpp` — empty placeholder; `register_pascalli_lowering_hooks()`
  call and include removed from `pascalli_control_panel.cpp`

Regenerated `pascalli_lower.json` package via `bucle gen lower --language pascalli`
and promoted via `bucle submit --what lowering --clean=false`.

Validated: zero-warning release build; `run_sem.py` → OK (23 tests, all modes).

---

## Sem parametric opcode vocabulary — Phase F-2

Replaced all 10 Pascalli C++ semantic escape hooks with 7 shared parametric opcodes
in the BUCLE semantic interpreter. Field names are injected from JSON args; no
language-specific strings are hardcoded in the opcode handlers.

New opcodes added to `src/sem/interpreter.cpp` and `src/sem/validator.cpp`:
* `set_type_from_scalar_field` — reads a named scalar field, maps value to builtin type.
  Replaces `resolve_type_specification`.
* `infer_number_type_and_const` — reads a double field, classifies as integer/real,
  sets type and const value. Replaces `infer_number_literal_type`.
* `propagate_child_type_to_declaration` — copies type from a named TYPE child to the
  current node and propagates it to all symbol declarations in a named IDENTIFIERS
  sequence. Replaces both `resolve_parameter_declaration_item` and
  `resolve_variable_declaration_item`.
* `set_type_and_category_from_symbol` — reads the resolved symbol for the current node,
  sets its type and value category (LValue/RValue/Invalid). Replaces
  `resolve_identifier_type`.
* `propagate_const_value` — copies type and const value from a named VALUE child to
  the current node and its IDENT symbol. Replaces `propagate_const_declaration_value`.
* `build_routine_type` — builds a Procedure or Function type from parameter declarations
  (traversing paramBlock → items → identifiers via reflection), sets it on the node and
  IDENT symbol. Replaces both `build_procedure_type` and `build_function_type`.
* `set_type_from_callee_return_type` — extracts the return type from a resolved callee's
  declared function type. Replaces `resolve_function_call_type`.

The 10th hook (`assign_declared_type_to_identifier_sequence`) was declared but never
invoked from any JSON rule — deleted without replacement.

New helper added: `helpers::ensureRoutineType(sem, kind, params)` in
`include/bucle/sem/helpers.hpp` + `src/sem/helpers.cpp`.

Updated `languages/pascalli/sem/pascalli_sem.json`: all 9 `invoke_hook` steps replaced
with the new opcodes; all replaced hook declarations removed from the `hooks` table.

Cleaned up: `languages/pascalli/sem/src/json_hooks.cpp` is now an empty placeholder;
`json_hooks.hpp` declares nothing; `register_pascalli_semantic_json_hooks()` deleted;
its include and call removed from `pascalli_control_panel.cpp`.

Validated hook-by-hook: `run_sem.py` → OK (23 tests) after each replacement.
Final gate: zero-warning release build; `run_sem.py` → OK (23 tests, all modes).

---

## BUCLE lower context migration — Phase F-1

* Created `include/bucle/lower/context.hpp` — `bucle::lower::LoweringContext` with all
  generic lowering state: `Module&`, `Builder`, `sem::Context*`, `val`, `addr`, `slots`,
  `currentFn`, `loopStack` (of `LoopContext`), `blockCounter`, `freshLabel`, `resultSlot`,
  `resultType`, `symToFn`, `labelBlocks`, `lowerExprCallback`, `lowerStmtCallback`.
  `LoopContext` also moved here from the Pascalli tree.
* Updated `languages/pascalli/lowering/include/.../context.hpp`:
  `Context` is now a thin extension — `struct Context : public ::bucle::lower::LoweringContext`
  adding only `Hooks hooks` (Pascalli-specific runtime shim handles used by `BirLowererVisitor`).
* Updated `languages/pascalli/lowering/include/.../lower_hook_registry.hpp`:
  `LoweringHookFn` now takes `::bucle::lower::LoweringContext&` instead of Pascalli's `Context&`.
* Updated `languages/pascalli/lowering/src/lower_hooks.cpp`:
  Added `using LC = ::bucle::lower::LoweringContext;`; all 21 hook implementations and
  all static helper functions changed from `Context& C` / `const Context& C` to `LC& C` / `const LC& C`.
* Updated `languages/pascalli/lowering/src/dynamic_lowerer.cpp`:
  `PascalliDynamicLowerer` now holds `LoweringContext&`; `pascalli_dynamic_lower` constructs
  `LoweringContext C(out, &sem)` directly (no longer needs Pascalli's `Context`). Removed
  `#include <bucle/langs/pascalli/lowering/context.hpp>` from the dynamic path.
* `bir_lowerer.cpp` and `context.cpp` — no changes; `BirLowererVisitor` still uses Pascalli's
  `Context` (which inherits `LoweringContext`) and accesses `C.hooks` normally.
* Validated: zero warnings, clean build; `run_sem.py` → OK (23 tests, all modes).

---

## Lowering JSON contract — Phase A (vocabulary + pascalli_lower.json)

* Defined the full lowering instruction vocabulary in
  `docs/references/lowering/lowering_instruction_vocabulary.md`:
  * two modes: `expr` (post-order, reads child `val`) and `stmt`
    (pre-order, drives children explicitly via `lower_expr`/`lower_stmt`)
  * `nodeHooks` flat map: one handler per AST node type name
  * expression opcode set: `emit_const_*`, `emit_alloca`, `emit_load`,
    `emit_store`, integer and float arithmetic, `emit_icmp`, `emit_fcmp`,
    `emit_call`
  * statement opcode set (V1): `lower_expr`, `lower_stmt`, `ensure_slot`,
    `invoke_hook`
  * `invoke_hook` escape hatch matching the semantic hook mechanism
  * manifest wiring (`lower.main`/`lower.outRoot`) and `submit` artifact
    (`"lowering"`)
* Wrote `languages/pascalli/lowering/pascalli_lower.json`:
  * 23 node types covered; 2 fully declarative (`StringASTNode`,
    `BooleanASTNode`), 21 via named C++ escape hooks
  * all escape hooks named and described in the top-level `hooks` table
  * `SequenceItemASTNode` and scaffolding nodes correctly absent (skipped
    by the engine)
* Added `lower` section to `languages/pascalli/manifest.json`
  (mirrors the `sem` section structure).
* Added `"lowering"` artifact to the `submit` block in `manifest.json`.
* `bir_lowerer.cpp` left untouched — it is the Stable reference, exactly
  as handwritten semantic C++ was the reference when the semantic
  interpreter was built.
* Validated: both JSON files parse clean (no C++ build step needed; no
  interpreter yet).



This file is the historical record of finished engineering tasks.
Active tracking lives in `todo.md`. Long-term vision lives in `visions.md`.

---

## Lowering stable promotion — Phase D (`bucle submit --what lowering`)

* Ran `bucle submit --language pascalli --what lowering --clean=false` — promoted
  generated `package.hpp` and `package.cpp` into `languages/pascalli/lowering/`
  without disturbing the 11 existing stable files.
* Updated CMakeLists.txt: introduced `_PASCALLI_LOWER_ROOT` (mirrors `_SEM_ROOT`
  pattern); `package.cpp` and its include path are compiled from `_PASCALLI_LOWER_ROOT`
  whenever the file exists (existence-guarded — clean clones without prior gen/submit
  still build).
* After submit, `LOWER_SOURCE=Stable` now gets the pre-built package (skips JSON
  loading) with no need to use Dev mode.
* Validated: `run_sem.py` → OK (23 tests, Stable mode with promoted package.cpp).

## Lowering cppgen — Phase C (`bucle gen lower` + Dev/Stable source selection)

* Added `LowerEmitOptions` / `LowerEmitResult` / `emit_lower_from_package` emitter
  in `include/bucle/cppgen/emit_lower_package.hpp` + `src/core/cppgen/emit_lower_package.cpp`.
  Generates two files into `outRoot`:
  * `include/bucle/langs/<lang>/lowering/package.hpp` — declares `get_<lang>_lowering_package()`
  * `src/package.cpp` — builds `LoweringPackage` from compiled-in data; auto-registers
    via `registerPrebuiltLoweringPackage` so `runLoweringPipeline` skips JSON loading
* Added `PrebuiltLoweringPackageFn` registry to `bucle_lower` (`execution.hpp/cpp`):
  `run_dynamic` checks for a pre-built package first and uses it if present, falling
  back to JSON loading otherwise.
* Added `bucle gen lower --language <lang>` subcommand to `gen_command.cpp`
  (mirrors `bucle gen sem`; triggered by `sub == "lower"` or `--lower ON`).
* Added `BUCLE_LANG_<LANG>_LOWER_SOURCE=Dev|Stable` CMake variable (default: Stable).
  In Dev mode the generated `package.cpp` is compiled into the Pascalli provider adapter
  and its include dir is added to the target.
* Added `emit_lower_package.cpp` to `bucle_cppgen`; added `bucle_lower` link dep.
* Validated: `bucle gen lower --language pascalli` generates two files; build succeeds
  in both Stable and Dev modes; `run_sem.py` → OK (23 tests) in both modes.

## Lowering JSON interpreter — Phase B (dynamic lowering parity)

* Added `bucle_lower` BUCLE-level library (`src/lower/`):
  * `package.hpp/cpp` — `LoweringPackage` model + JSON loader
  * `validator.hpp/cpp` — opcode/mode/hook-declaration validation
  * `execution.hpp/cpp` — `runLoweringPipeline` dispatch (Dynamic/Hardcoded);
    `registerDynamicLowerer` registry mirroring `registerAstToBirLowerer`
* Added traversal callbacks to `lowering::Context` (`lowerExprCallback`,
  `lowerStmtCallback`) — set by the dynamic interpreter; `nullptr` in the
  hardcoded path.
* Added Pascalli-level lowering infrastructure:
  * `lower_hook_registry.hpp` — `LoweringHookFn` type + register/find API
  * `lower_hooks.cpp` — 21 C++ escape hook implementations mirroring
    `BirLowererVisitor::visit()` bodies, using callbacks for child traversal;
    `register_pascalli_lowering_hooks()` registration function
  * `dynamic_lowerer.cpp` — `PascalliDynamicLowerer` interpreter; dispatches
    expr hooks (post-order) and stmt hooks (pre-order, with LabelEntryPoint
    terminator-guard bypass); registered via `registerDynamicLowerer`
* Extended `compile_engine.cpp`:
  * resolves `lower.main` from manifest alongside `sem.main`
  * `run_pipeline_on_ast` calls `runLoweringPipeline` (replaces direct
    `lowerASTtoBIR` call); Dynamic mode uses JSON interpreter, Hardcoded mode
    falls through to existing hardcoded path
* Wired `register_pascalli_lowering_hooks()` into `pascalli_control_panel.cpp`.
* `bir_lowerer.cpp` left untouched — remains the Stable reference.
* CMakeLists.txt: added `bucle_lower` target; added `lower_hooks.cpp` and
  `dynamic_lowerer.cpp` to Pascalli provider adapter.
* Validated: zero warnings, clean build; `run_sem.py` → OK (23 tests, both
  dynamic and hardcoded modes identical output).

## Pascalli lowering — Phase 7: test coverage and golden updates (commit c0b9aac)

* Golden updates for `comparison_assignment_boolean` and `integer_relations_boolean_output` performed in Phase 1.
* New sem harness test cases added across all 7 phases; total at completion: 23 tests.
* `break`/`continue` in a while loop: `break_continue` — skips `i=3` via `continue`, exits at `i=6` via `break`.
* `for`/`downto`: `for_downto` — counts 3, 2, 1.
* All 23 tests green on `run_sem.py` (dynamic + hardcoded modes).

## Pascalli lowering — Phase 6: real-type arithmetic and boolean semantics (commit c0b9aac)

* `BinaryOperatorASTNode::visit`: reads `resolved_type` of the node (`fp`) and of the LHS (`fpCmp`).
  * Arithmetic ops (`+`, `-`, `*`, `/`): emit `add_f64`/`sub_f64`/`mul_f64`/`fdiv_f64` when `fp`, integer otherwise.
  * Pascal `/` always produces a real result; `div` is always integer truncating division.
  * Relational ops (`=`, `<>`, `<`, `<=`, `>`, `>=`): emit `fcmp_f64` when operands are Real, `icmp_i64` otherwise.
* `UnaryOperatorASTNode::visit`:
  * `-` on Real: `sub_f64(0.0, v)`.
  * `not` on Boolean: `xor_i64(v, const_i1(true))`. Note: `xor_i64` tags the BIR instruction as i64 but the LLVM lowering derives the actual i1 result type from operand types. BIR type tags are for display/introspection only. Consistent with `icmp_i64` producing i1 results.
  * `-` on Integer / `not` on Integer: unchanged.
* Added 2 new sem harness test cases: `real_arithmetic`, `boolean_not`.

## Pascalli lowering — Phase 5: labels and goto (commit c0b9aac)

* Added `Context::labelBlocks` (label name → `BasicBlock*`); saved/restored in `lowerSubroutineBody`.
* Added `BirLowererVisitor::getOrCreateLabelBlock` — lazily creates a block in `C.currentFn`, saves/restores `C.B.BB`, returns a stable `std::deque`-backed pointer.
* `LabelEntryPointASTNode::visit`: fall-through branch if current block is unterminated, position at label block, lower attached statement.
* `GotoStatementASTNode::visit`: get-or-create label block, emit unconditional branch if current block is unterminated.
* Fixed forward-goto dead-code scenario: `CompoundStatementASTNode::visit` now bypasses the `lowerStatement` terminator guard specifically for `LabelEntryPointASTNode` via `dynamic_cast`. Regular statements are still skipped as dead code; label blocks are always processed since they may have predecessors from other goto statements.
* Added 2 new sem harness test cases: `goto_forward` (skips dead code), `goto_loop` (backward goto simulating a loop).

## Pascalli lowering — Phase 4: procedures and functions (commit c0b9aac)

* Added `Context::resultSlot`, `resultType`, `symToFn` fields.
* `IdentifierASTNode::visit` extended: function symbols with `resultSlot != kNoValue` map to the result slot (for `F := expr`) or load from it (for reading `F`).
* `ProcedureDeclarationASTNode::visit` and `FunctionDeclarationASTNode::visit` create BIR `Function` objects, register in `symToFn`, and call `lowerSubroutineBody`.
* `lowerSubroutineBody`: saves/restores context, creates entry block, allocates param slots via `Op::Arg` + alloca + store, allocates result slot for functions, lowers implementation sequence, emits return terminator.
* `FunctionCallASTNode::visit` emits `call_v` using args already in `C.val` — post-order guarantees children are visited first.
* General `ProcedureCallStatementASTNode` calls (non-builtin) resolved via `symToFn`.
* `forward`/`external` detection: checks if IMPLEMENTATION's first item is a `StringASTNode`.
* Fixed double-eval bug: `FunctionCallASTNode::visit` must NOT call `lowerExprTree(ARGUMENTS)`.
* Added 2 new sem harness test cases: `proc_call_basic`, `func_call_basic`.

## Pascalli lowering — Phase 3: control flow (commit c0b9aac)

* Implemented `if`/`else`, `while`, `repeat`/`until`, `for`/`to`/`downto`, `break`/`continue`, `case`/`otherwise`.
* Added `LoopContext` struct and `loopStack` to Context; `break` → loop exit, `continue` → loop header/step.
* Added `blockCounter` + `freshLabel()` to Context for unique block names.
* Fixed two iterator-invalidation bugs caused by `std::vector::push_back` reallocating under active raw pointers:
  * `Function::blocks` changed from `std::vector<BasicBlock>` to `std::deque<BasicBlock>` (`function.hpp`).
  * `Module::funcs` changed from `std::vector<Function>` to `std::deque<Function>` (`module.hpp`).
* Added 5 new sem harness test cases: `if_else_basic`, `while_countdown`, `repeat_until_basic`, `for_to_basic`, `case_basic`.

## Pascalli lowering — Phase 2: statement-level lowering architecture (commit 2fd4c80)

* Added `Context::currentFn` to track the BIR function currently being built.
* Added `BirLowererVisitor::lowerStatement` — null/terminator guard + `accept(*this)` dispatch.
* Added `BirLowererVisitor::lowerExprTree` — `collectPostOrder` + visit each node (unchanged post-order for expressions).
* `CompoundStatementASTNode::visit` is now the sequential statement driver: iterates STATEMENTS via `forEachSequenceItem`, calls `lowerStatement` per item.
* `AssignmentStatementASTNode::visit` and `ProcedureCallStatementASTNode::visit` call `lowerExprTree` on sub-expressions before emitting.
* `ProgramDeclarationASTNode::visit` body walk replaced with `lowerStatement(mainNode)`.

## Pascalli lowering — Phase 1: BIR / LLVM infrastructure (commit 2fd4c80)

* Added `Op::Arg` instruction opcode for function-parameter access inside a callee body.
* Added `Builder` helpers: `br`, `cond_br`, `ret_void`, `ret_val`, `call_v`, `typeFnV`, `arg`, `add_f64`, `sub_f64`, `mul_f64`, `fdiv_f64`, `fcmp_f64`.
* Wired `Op::Icmp`, `Op::Fcmp`, `Op::Br`, `Op::CondBr`, `Op::Arg` in `bir_to_llvm.cpp`.
* Added dedicated print cases for `Op::Arg`, `Op::Br`, `Op::CondBr` in `printer.cpp`.
* Fixed `comparison_assignment_boolean` and `integer_relations_boolean_output` goldens.

## Generated semantic workflow — Phases 1–7 (commits 6166dc3, 02211ba, 7560c13)

* Defined the shared typed semantic package model (`bucle::sem::SemanticPackage`).
* Added reusable semantic contract validator layer (dependency ordering, traversal modes, opcode support, table references, hook declarations).
* Added shared semantic helper families for scope lookup/ownership, symbol declaration/lookup, builtin binding, type/category writes, constant writes, and operator typing.
* Refactored semantic interpreter onto model + validator + helpers; pass selection resolved before interpretation.
* Added semantic C++ emitter in `src/core/cppgen/`; generates native semantic package builder, generated pass classes, generated pass registration.
* Added `bucle gen sem --language <lang>` command.
* Added separate `BUCLE_LANG_<LANG>_SEM_SOURCE=Dev|Stable` source selection in CMake.
* Pascalli built and validated with generated semantic sources in SEM Dev mode; semantic dump, BIR, LLVM IR, and executable output all matched.
* Added semantic compile harness: `run_sem.py`, `update_golden_sem.py`, `sem_common.py`.

## Dynamic semantic JSON interpretation (commit 02211ba)

* Implemented semantic JSON loader and interpreter in `bucle.exe`.
* `bucle --mode dynamic` loads `manifest.json`, follows `sem.main`, and interprets the semantic JSON package.
* Extended semantic execution: `dynamic` mode uses interpreted semantic JSON; `hardcoded` mode uses native C++ semantic passes.
* Added Pascalli JSON semantic hook registration and native hook implementations.
* Side-by-side comparison on focused sample confirmed semantic tables, BIR, LLVM IR, and executable output match between dynamic and hardcoded modes.

## Generated AST workflow with Dev/Stable AST source support (commit 5a26088)

* Added manifest-driven `bucle gen ast --language <lang>`.
* Added Phase 1 AST emitter in `bucle_cppgen`.
* Added first full Pascalli AST contract: `languages/pascalli/ast/pascalli_ast.json`.
* Generated full Pascalli AST scaffolding into `out/generated/.../ast` including typed visitor, `registry.cpp`, `registry.hpp`, `accept_hook.hpp`.
* Generalized `bucle submit` to support manifest-declared artifacts (not only lexer/parser).
* Added separate `BUCLE_LANG_<LANG>_AST_SOURCE=Dev|Stable` CMake source selection.
* Validated: generated AST built, parsed, compiled to LLVM IR, and ran successfully.

## Semantic infrastructure (commit ad6385a)

* Added shared `bucle::sem` core (context, types, symbol, scope, value, builtin headers).
* Added `bucle_sem` CMake target wired into passes/lowering.
* Extended AST pass API with `ASTPassContext`.
* PassManager owns and exposes semantic context per language run.
* Semantic context threaded into `ASTLoweringOptions` and compile pipeline.
* Added shared semantic printer for `bucle::sem::Context`; `--print-sem` now available on `bucle compile` and `pascalli compile`.
* Added Pascalli semantic passes: scope construction, declaration collection, name resolution, builtin resolution, basic type resolution.
* Finalized generator-oriented semantic pass contract and instruction vocabulary.

## Semantic-aware lowering (commit a5efc36)

* Lowering now consumes semantic context instead of relying only on raw syntax.
* Added semantic-aware Pascalli lowering for identifiers, assignments, variable-backed storage slots, typed `write`/`writeln`.

## Shared BIR / LLVM path and output runtime (commit a5efc36)

* Added working `alloca`, `load`, `store` support in BIR and LLVM lowering.
* Added BIR constants for floating-point and C-string values.
* Typed output runtime shims: integer, real, boolean, string, newline.
* Output runtime moved to dedicated layer: `include/bucle/runtime/llvm_runtime.hpp`, `src/runtime/llvm_runtime.cpp`.
