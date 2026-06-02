# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Ongoing

### GEN-RESET - Safe language factory reset and JSON-owned integration wiring

**Status:** GR-0 through GR-9 implemented and validated.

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

#### Safety rules while GEN-RESET is active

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

#### Target JSON source-of-truth model

Adopt `schemaVersion: 2` in `languages/<lang>/manifest.json`. Keep behavioral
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

Recommended manifest shape:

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
    "lexer":    { "enabled": true,  "inventory": "derived", "root": "lexer" },
    "parser":   { "enabled": true,  "inventory": "derived", "root": "parser" },
    "ast":      { "enabled": true,  "inventory": "derived", "root": "ast" },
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
    "root": "bootstrap",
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
  "schemaVersion": 2,
  "language": "buchar",
  "files": [
    {
      "artifact": "lowering",
      "source": "lowering/src/lowering_registry.generated.cpp",
      "destination": "lowering/src/lowering_registry.generated.cpp",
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

#### Historical containment rules (superseded by GEN-RESET GR-8)

These rules record the pre-indexed-submit emergency restrictions. They are no
longer active; the Ongoing GEN-RESET section above is authoritative.

- Do **not** run `bucle submit --what all` for any language.
- Do **not** submit `init` artifacts for BUCHAR, PASCALLI, or BUBAS.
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

GEN-8 complete — see `done.md`.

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
[`docs/references/architecture/fmt_system_reference.md`](references/architecture/fmt_system_reference.md).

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
