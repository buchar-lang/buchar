<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-RESET - Safe language factory reset and JSON-owned integration wiring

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

### Current audit findings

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

### Implemented safety rules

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

### Implemented JSON source-of-truth model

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

### Stage GR-0 - Baseline and regression harness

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

### Stage GR-1 - Exact generated output inventory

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

### Stage GR-2 - Hardened indexed submit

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

### Stage GR-3 - Separate bootstrap from regeneration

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

### Stage GR-4 - Generated composition adapters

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

### Stage GR-5 - Generated CMake composition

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

### Stage GR-6 - Migrate PASCALLI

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

### Stage GR-7 - Migrate BUBAS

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

### Stage GR-8 - Migrate BUCHAR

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

### Stage GR-9 - Full factory-reset validation and documentation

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
