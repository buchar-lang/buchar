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

#### GEN-3 — Generate composition wrappers

Scope: emit mechanical registration wrappers from JSON contracts so handwritten
implementation files contain only language policy, never pipeline wiring. Mirrors the
AST model where all `.hpp`/`.cpp` adapter glue is generated.

Generated files (`.generated` suffix marks them as machine output):

- `sem/src/semantic_registry.generated.cpp` — calls `registerSemStateHook` for each
  hook declared in `*_sem.json "extensions"`
- `lowering/src/lowering_registry.generated.cpp` — calls `registerDynamicLowerer`,
  `registerLanguageOpcodes`, `registerLangOpcodeDispatcher`, and
  `registerLanguageRuntime` from `*_lower.json "extensions"` data
- `interface/src/language_init.generated.cpp` — replaces handwritten
  `*_control_panel.cpp` wiring with generated calls driven by the manifest
- `cmake/<lang>_init.generated.cmake` — source list derived exclusively from
  `manifest.json "generatedSources"` and `"handwrittenSources"`; replaces all
  hand-maintained and bootstrap-generated CMake fragments

Emitter additions in `src/gen/`:

- `emit_sem_registry.cpp` — generates the sem hook registration wrapper
- `emit_lower_registry.cpp` — generates the lowering registration wrapper
- `emit_lang_init.cpp` — generates the language-init wrapper
- Extend `emit_init_wiring.cpp` to read `manifest.json` source lists instead of
  hardcoding bootstrap file names

All emitters verify that declared handwritten files exist before writing output.

**Prerequisite — per-language snippet extraction audit (must precede wrapper generation):**
Before generating wrappers for any language, audit every generated file in the stable
language tree for handwritten patches — code added by hand to a file the generator
would later overwrite. For each patch found:

1. Identify the correct extension file as the permanent home for the patch:
   - sem hook logic → `sem/src/json_hooks.cpp` (declared in the extension header
     referenced by `*_sem.json "extensions.hookHeader"`)
   - Tier C lowering implementations → `lowering/src/<lang>_lower_ops.cpp` (declared
     in `lowering/include/.../lower_ops.hpp`, referenced by `*_lower.json
     "extensions.opcodeHeader"`)
   - mechanical wiring calls (register…) → will be replaced by the generated
     `lowering_registry.generated.cpp`; they have no permanent handwritten home
2. Move the patch into the extension file; expose it through the extension header.
3. Add a temporary direct call from the still-unmodified generated file to the
   extension function; verify the build and all harnesses still pass.
4. Only then replace the temporary call with the generated wrapper mechanism and
   proceed with emitter changes.

This sequence ensures the pipeline is never broken at an intermediate step during
migration.

Validation: regenerate all three languages; generated wrappers compile; `run_sem.py`
and compile harnesses pass; no handwritten file is overwritten.

---

#### GEN-4 — Harden emitters: errors instead of silent stubs

Scope: replace `// Unhandled` silent no-ops in semantic and lowering emitters with
generator-time hard errors; enforce the three-site rule mechanically.

- `src/gen/emit_sem_passes.cpp`: any sem opcode present in `*_sem.json` but absent
  from the emitter causes `bucle gen` to exit non-zero with a named diagnostic
- `src/gen/emit_lower_package.cpp`: same for lowering opcodes; also enforce for every
  Tier C op declared in `"tierCOpcodes"` that all four sites are present:
  1. JSON declaration in `*_lower.json`
  2. handwritten header declares the implementation function
  3. generated dynamic registry wires the dispatcher
  4. generated hardcoded engine calls the implementation
- Add a regeneration-idempotence check to the test harness: `bucle gen + bucle submit`
  followed by `git diff --exit-code` must be clean for all three languages; a second
  cycle must also be clean

Validation: `bucle gen --language pascalli` fails on the three missing set-semantics
opcodes (expected; this is the GEN-5 trigger). BUBAS and BUCHAR gen pass clean.

---

#### GEN-5 — Migrate PASCALLI to the new contract

Scope: close all PASCALLI audit defects; make PASCALLI sem regeneration safe and
reproducible.

- **Step 0 — Extraction audit (prerequisite before any emitter work):** audit the
  stable PASCALLI generated files for handwritten patches and extract them to their
  permanent homes before touching the emitter:
  - `languages/pascalli/sem/src/passes.cpp` lines 153 and 513 — forward-declaration
    marking and late-validation logic: move into `json_hooks.cpp` (creating the
    dedicated hook function and exposing it through the sem extension header); add a
    temporary direct call from `passes.cpp` to the hook function; verify
    `run_sem.py` still passes; this extraction makes the logic portable before the
    JSON hook wiring replaces it
  - `languages/pascalli/sem/src/passes.cpp` line 330 — set-semantics implementations
    (`resolve_set_type_spec`, `resolve_set_element_range_type`,
    `resolve_set_literal_type`): these belong in the generated `passes.cpp`, not in
    an extensions file — the shared emitter simply does not generate them yet; mark
    each block with a `// GEN-5: to be generated` comment; do not move them; they
    will be replaced by correctly generated code after the emitter gap is closed
    (next bullet)
  - Rebuild and verify `run_sem.py` passes in full before proceeding

- **Forward-declaration semantics (audit finding P4):** extract the forward-declaration
  marking and validation logic from the handwritten section of `passes.cpp` into a
  `hook_call` rule in `pascalli_sem.json` and a registered C++ hook in `json_hooks.cpp`;
  wire it through both dynamic interpreter and hardcoded emitter paths so the generated
  `passes.cpp` alone is sufficient
- **Set-semantics emitter gaps (audit finding P3):** implement the missing
  `resolve_set_type_spec`, `resolve_set_element_range_type`, and
  `resolve_set_literal_type` codegen branches in `emit_sem_passes.cpp` so that both
  pipelines are equivalent and sem submission is safe
- **Runtime materialization (audit finding P5):** declare `pascalli_runtime.cpp` in
  `manifest.json "handwrittenSources"`; reference its registrar from
  `pascalli_lower.json "extensions.runtimeRegistrar"`; generate the CMake line from
  the manifest instead of maintaining it by hand
- **Submit-script defaults (audit finding P2):** update
  `src/scripts/windows/generators/submit_pascalli.bat` to default `WHAT=lowering`,
  `BACKUP=OFF`, `CLEAN=OFF`; require explicit override for broader operations
- **Documentation fix (audit finding P7):** correct `docs/cli/gen.md:311` —
  `--what lower` → `--what lowering`
- Regenerate, submit, build Dev + Stable, run `run_sem.py` to full parity

Validation: `run_sem.py` passes; Dev and Stable builds produce identical sem output;
a second gen + submit cycle leaves `git diff` clean.

---

#### GEN-6 — Migrate BUBAS to the new contract

Scope: close all BUBAS audit defects; move mechanical wiring out of the handwritten
`dynamic_lowerer.cpp` into the generated lowering registry wrapper.

- **Step 0 — Extraction audit (prerequisite before wrapper generation):** audit
  `languages/bubas/lowering/src/dynamic_lowerer.cpp` for any Tier C op logic that
  is inlined there rather than delegating to `bubas_lower_ops.cpp`:
  - For each inline Tier C implementation found: move it to `bubas_lower_ops.cpp`
    and declare it in `bubas_lower_ops.hpp`; replace the inline body in
    `dynamic_lowerer.cpp` with a call to the extracted function; verify
    `python tests/bubas/harness/run_compile.py` still passes at each step
  - The resulting `dynamic_lowerer.cpp` should contain only: the
    `bubas_dynamic_lower` DynamicLowerFn, the opcode dispatch table (calls
    into functions declared in `bubas_lower_ops.hpp`), and the three wiring
    registration calls (`registerDynamicLowerer`, `registerLanguageOpcodes`,
    `registerLangOpcodeDispatcher`) that will subsequently move to the generated
    registry wrapper
  - Verify that no language-specific logic lives in `bubas_control_panel.cpp`
    beyond what the generated language-init wrapper will handle; any semantic
    extension state that belongs in a handwritten file should be identified and
    placed in `json_hooks.cpp` or an equivalent extension file before migration
  - Rebuild and verify the full BUBAS compile harness passes before proceeding

- **Generated lowering registry (audit finding B1/B2):** move `registerDynamicLowerer`,
  `registerLanguageOpcodes`, `registerLangOpcodeDispatcher` calls out of
  `dynamic_lowerer.cpp` into `lowering_registry.generated.cpp`; the handwritten file
  retains only `bubas_dynamic_lower` and opcode dispatch logic
- **Generated CMake (audit finding B2):** declare `context.cpp`, `lower_hooks.cpp`,
  `dynamic_lowerer.cpp`, `bubas_lower_ops.cpp`, `bubas_runtime.cpp` in
  `manifest.json "handwrittenSources"`; remove the nonexistent `bir_lowerer.cpp`
  assumption; generate correct CMake from manifest
- **Tier C dispatcher generation (audit finding B6):** generate the Tier C opcode
  dispatcher body from `bubas_lower.json "tierCOpcodes"` rather than maintaining it
  by hand; missing emitter branches become fatal generator errors
- **Semantic factory safety (audit finding B7):** replace the silent no-op for missing
  pass factories with a fatal diagnostic in `pass_manager.cpp`, or remove the
  placeholder default-plan registration from `bubas_control_panel.cpp` until real BUBAS
  semantics are implemented
- **Documentation (audit finding B4):** update `docs/cli/gen.md:251` and
  `docs/cli/submit.md:135` — remove the incorrect claim that `submit --what init` is
  always safe
- Run the full BUBAS compile parity harness after migration

Validation: `python tests/bubas/harness/run_compile.py` passes 15/15 in dynamic and
hardcoded modes; `bucle gen + bucle submit --what all` leaves `git diff` clean.

---

#### GEN-7 — Migrate BUCHAR to the new contract and fix language bugs

Scope: close all BUCHAR audit defects; correct four medium-severity language bugs
uncovered by the audit.

Note: no Step 0 extraction audit is needed for BUCHAR. BUCHAR-1 built the handwritten
extension files (`lower_ops.cpp`, `json_hooks.cpp`, `context.cpp`, `buchar_runtime.cpp`)
as separate files from day one; no manual patches live inside generated BUCHAR files.
The migration here is structural re-wiring only, not code extraction.

**Language bug fixes (audit findings BU3–BU6):**

- **BoolLiteral always false (finding BU3):** change the `BoolLiteralASTNode` hook in
  `buchar_lower.json` from legacy positional arguments to `"args": { "value": "..." }`
  to match the shared dynamic interpreter (`interpreter.cpp:247`) and hardcoded emitter
  (`emit_lower_package.cpp:456`); add a test case that exercises `true` and `false`
  literals
- **Print dispatch incomplete (finding BU4):** replace the single `buchar_print_i64`
  binding in `buchar_lower.json` with type-dispatched entries for `i64`, `f64`, and
  `bool`; the shared `emit_std_function` Print case already infers argument type — the
  JSON must supply the correct per-type function names
- **Let immutability discarded (finding BU5):** add `SymbolKind::Let` (or equivalent
  immutability flag) to the shared semantic interpreter so `"kind": "Let"` declarations
  are not silently downgraded to mutable `Variable`; propagate the immutability flag
  through BIR and lowering; add a test case that verifies assignment to a `let` binding
  is rejected
- **Duplicate provider registrar (finding BU6):** remove the static no-op AST-to-BIR
  registrar from `provider_adapter.cpp`; registration belongs exclusively in
  `buchar_control_panel.cpp` via `BUCLE_REGISTER_LANGUAGE_INIT`

**Contract migration (audit findings BU1–BU2):**

- Declare `lower_ops.cpp`, `buchar_runtime.cpp`, `context.cpp`, `lower_hooks.cpp`,
  `json_hooks.cpp` in `manifest.json "handwrittenSources"`; reference Tier C registrar
  and runtime from `buchar_lower.json "extensions"`
- Generate correct CMake from manifest (removes the erroneous `bir_lowerer.cpp`
  reference, adds the missing files)
- **Unhooked nodes (finding BU2):** add placeholder `warn_unimplemented` hooks in
  `buchar_lower.json` for `BasedimDeclASTNode`, `DimDeclASTNode`,
  `LetSymbolicDeclASTNode`, `ForASTNode`, and `UnsafeASTNode` so they emit a compiler
  warning rather than silently vanishing from BIR; these remain stubs until BUCHAR-2
  and BUCHAR-3 implement them properly
- Add BUCHAR documentation under `docs/languages/buchar/`
- Extend `tests/buchar/harness/run_compile.py` to cover the BoolLiteral and Print
  dispatch cases

Validation: all six existing BUCHAR test cases pass; new BoolLiteral and Print dispatch
cases pass; `git diff` clean after gen + submit cycle.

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
