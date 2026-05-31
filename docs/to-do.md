# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### BUCHAR language implementation

Language contract: `docs/languages/buchar/language_contract.md`
Design rationale: `docs/languages/buchar/design_visions_and_plans.md`

BUCHAR-0 complete — see `done.md`.

BUCHAR-1 complete — see `done.md`.

#### BUCHAR-2 — Physical dimension system

Scope: `basedim`, `dim`, `quantity[...]`, `SIUnits.bu`, dimension checker.

- `basedim name;` grammar and AST node
- `dim name = dim_expr;` grammar and AST node
- `quantity[dim_expr]` as a type annotation (parsed, resolved, dimension-checked)
- `SIUnits.bu` standard library file: 7 SI base dimensions + standard derived units
- Dimension-checking semantic pass: exponent-vector arithmetic; rejects dimension
  mismatches and `float`/`quantity` confusion at use sites
- Dimension inference for symbolic expression result type annotation `->` checking
  (even before symbolic VM exists, the annotation `-> quantity[D]` on a `let`
  value declaration must be checked)

Validation: reference program declarations (`let k: quantity[newton/meter]`,
`let m: quantity[kilogram]`) parse, type-check, and compile. Dimension error
programs are rejected with correct diagnostics.

---

#### BUCHAR-3 — Symbolic expressions and Symbolic VM (milestone 1 complete)

Scope: symbolic expression declarations, symbolic operators (`@d`, `@simplify`),
Symbolic VM stage (S2), numeric evaluation. Milestone 1 reference program
compiles and produces correct output.

- `let name(formals): dim_type = expr;` — symbolic expression declaration
- Formal variable vs. captured constant distinction in the semantic pass
- Symbolic VM stage (S2): dedicated pre-lowering pass that walks the AST,
  eliminates `@...` nodes by computing their symbolic results, and produces
  a clean AST for BIR lowering
  - `@d[x]` — partial derivative (polynomial and product/chain rule)
  - `@d[x:n]` — nth derivative
  - `@simplify` — algebraic simplification to canonical polynomial form
- Symbolic call as substitution: `name(arg_exprs)` where callee is a symbolic
  expression resolves as symbolic substitution, not runtime call
- Zero-argument symbolic expressions lower to compile-time constants
- Numeric evaluation: `f(concrete_values)` evaluates a symbolic expression
  numerically (result is `float` / `quantity`)
- Pipeline operator `|>` desugared to nested prefix application in the parser

Validation: reference program (contract Section 12) compiles, runs, and produces
the correct numeric values for `equilibriumForce` and `effectiveStiffness`.
Parity harness passes (dynamic == hardcoded).

---

#### BUCHAR-4 — Full symbolic operator set and @eval

Scope: remaining symbolic operators; `@eval` partial application.

- `@int[x]`, `@int[x=a..b]` — indefinite and definite integral
- `@expand`, `@factor`, `@canonical`
- `@substitute[x=a, ...]` — explicit substitution
- `@series[x=p, order=n]` — Taylor expansion
- `@text`, `@latex` — symbolic expression → string
- `@units`, `@dimension` — infer/check unit/dimension
- `@eval[bindings] expr` — named full evaluation (Form B) and partial
  application (Form C): partial subset of free variables → new symbolic expression

---

#### BUCHAR-5 — Collections, matrix types, and standard library

Scope: `Vector[T]`, `Matrix[T, storage=...]`, sparse formats, built-in solvers.

- Generic type parameters: `Matrix[T, storage=S]`
- Dense and CSR/CSC/COO/LIL storage formats as distinct semantic types
- `SparseMatrix[T, F]` and `DenseMatrix[T]` aliases
- Safe mutable value views (`with values := K.values_view(mut=True):`)
- `unsafe` block: raw pointer access
- Typed option records (`type Name: fields.`)
- Keyword argument passing and `**opts` unpacking
- Standard library: linear algebra, sparse solver interface

---

### Semantic generation

- Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

- Nested procedure declarations inside a procedure body.
- Static link (parent frame pointer) passed as hidden first argument.
- Access to enclosing scope variables through the static link.
- Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCLE infrastructure phases

#### B1 — Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized (current model,
implemented via `llvm_runtime.cpp`) or is externalized as a separately compiled
and linked library. Decision must account for PASCALLI distribution and the
longer-term BUCHAR deployment model.

Note: SEP-2 is complete — runtime is now organised with language runtimes
registered via `registerLanguageRuntime`. B1 can now be evaluated with that
clean foundation.

---

### GEN — Generator and submit contract safety

**Audit trigger:** A cross-codebase audit (May 2026) found critical defects in the
`bucle gen` → `bucle submit` pipeline for PASCALLI, BUBAS, and BUCHAR. The root cause
is that `bucle gen` emits files that overlap with handwritten canonical sources, and
`bucle submit` promotes them by directory-tree copy rather than by an explicit file
index.

**Primary design rule (target state):**

> `bucle gen` and `bucle submit` must always be safe, repeatable, and idempotent.
> Generated files and handwritten files must never overlap.
> JSON contracts must explicitly describe both sets.
> Generated wrappers compose handwritten extensions into the final compiler pipeline.

This mirrors the existing AST model: canonical JSON inputs (`.bgsyn` + `*_ast.json`)
drive complete generated integration code; handwritten language policy lives in separate
files and is linked through generated adapters. The same model must apply uniformly to
the sem, lowering, CMake, and init layers.

#### Immediate containment rules (enforced until GEN-1 through GEN-4 are complete)

- Do **not** run `bucle submit --what all` for any language.
- Do **not** submit `init` or `init-scaffold` artifacts for BUCHAR, PASCALLI, or BUBAS.
- Do **not** run `src/scripts/windows/generators/submit_pascalli.bat` — its defaults
  (`BACKUP=ON`, `CLEAN=ON`, `--what ALL`) will destroy handwritten files.
- Submit only narrow verified artifacts: `ast`, `lexer`, `parser`, `fmt`, and
  `lowering` where byte-identity with stable output is already confirmed.
- Treat PASCALLI `sem` submission as unsafe until GEN-5 closes the emitter gaps and
  the forward-declaration hook is wired through JSON.

---

GEN-1 complete — see `done.md`.

---

GEN-2 complete — see `done.md`.

---

GEN-3 complete — see `done.md`.

---

GEN-4 complete — see `done.md`.

---

GEN-5 complete — see `done.md`.

---

GEN-6 complete — see `done.md`.

---

GEN-7 complete — see `done.md`.

---

#### BUCHAR-1b — Let immutability (BU5, deferred from GEN-7)

Scope: enforce that `let` bindings are immutable and that assignment to a `let`-bound
identifier is rejected with a diagnostic.

Background: in GEN-7, `buchar_sem.json` emits `"kind": "Let"` for `LetValueDeclASTNode`
symbols. The shared semantic interpreter's `impl_sem_declare_symbol` does not recognise
`"kind": "Let"` and silently falls back to `SymbolKind::Variable` with `isMutable`
defaulting to `false`. However, the lowering pipeline's assignment op (`lower_assign`)
does not check `sym->isMutable`, so assignment to `let` bindings succeeds at runtime
when it should be rejected at compile time.

Required work:

- Decide whether to introduce `SymbolKind::Let` or to keep `SymbolKind::Variable` with
  `isMutable = false` and rely on the assignment op to enforce it
- In either case: verify that `impl_sem_declare_symbol` propagates `isMutable = false`
  when kind is "Let" (currently the fallback sets `isMutable = false` by default, which
  may be sufficient)
- In `lower_assign` (or its semantic validation step): add a check that the assignment
  target symbol's `isMutable` is `true`; emit a diagnostic if not
- Add a test case `tests/buchar/sem/t09_let_immutable/main.bu` that attempts assignment
  to a `let` binding and expects a compiler error (use `harness.skip` + expected error
  output, or a separate error-harness path)

---

#### GEN-8 — Enforce idempotence in harness

Scope: make regeneration-idempotence a gating harness check so no future language work
can silently break the gen → submit → build chain.

- For each language: run `bucle gen --language <lang>` + `bucle submit --language <lang>
  --what all`, then `git diff --exit-code` — non-zero exits block the pipeline
- Run a second gen + submit cycle and require zero diff (proves idempotence, not just
  convergence from a dirty state)
- Extend the harness to build Dev mode (`BUCLE_LANG_<LANG>_SOURCE=Dev`) after submit
  and verify its output matches the Stable build (closes the Dev/Stable divergence
  identified as audit finding P6)
- Document the full validation sequence in
  `docs/references/development/session_bootstrap_reference.md`

Validation: harness script exits zero for PASCALLI, BUBAS, and BUCHAR; a deliberate
one-line change to a handwritten source causes a diff-clean failure, proving the guard
works.

---

### BUCHAR preparation

- ARC framework (B0) is the primary shared infrastructure step toward BUCHAR.
  BUCHAR object types will register with `bucle_arc_register_type` the same way
  Pascalli strings do in L1b.
- The SEP refactoring (SEP-1 through SEP-3c, see `done.md`) addressed the open
  item "Identify which Pascalli semantic/lowering helpers are genuinely
  language-agnostic." Tier A ops are immediately reusable; Tier B ops are
  reusable via JSON parameterisation. BUCHAR will use both without modification,
  providing only its own function names in `buchar_lower.json`.
- Design a clearer long-term runtime ABI naming and ownership strategy (see B1).

---

### Source formatter — `bucle fmt`, `pascalli fmt`, `bubas fmt`

FMT-1 through FMT-4 are complete — see `done.md`. Architecture and opcode reference:
[`docs/references/architecture/fmt_system_reference.md`](../references/architecture/fmt_system_reference.md).

#### FMT-5 — Grammar annotation support for `fmt.json` skeleton generation (deferred)

The prerequisite (real `fmt.json` authoring experience for two languages) is now satisfied
by FMT-2 (Pascalli) and FMT-3 (BUBAS). Implementation may proceed when prioritized.

When ready:

- Extend the `.bgsyn` grammar parser to recognise optional `fmt:{}` annotation blocks
  (additive change; existing grammars remain valid)
- `bucle gen` gains the ability to produce a `<lang>_fmt.json` skeleton from annotated grammar
  rules; language developer starts from the skeleton and refines
- Reduces `fmt.json` authoring cost for future languages; does not replace `fmt.json` as the
  canonical source of truth

---

## Notes

- PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
- Final fixes must remain in canonical sources, not only in generated outputs.
- The `run_sem.py` harness is the gating validation path for any lowering change.
- Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
- Correct sem harness: `python tests/harness/python/run_sem.py`
- Correct test cases root: `tests/pascalli/sem/`
- Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
