# AI Agent Session Bootstrap Router

Use only the route matching the prompt. Run its discovery command first, then
open the smallest relevant source or test files. Do not use
`overview/implementation_status.md` as evidence of current support.

## Universal first step

```powershell
git status --short
rg -n "<prompt term>" docs/todo.md docs/visions.md
```

Read `docs/todo.md` only when planning multi-step work. Search `docs/done.md`
only for a named historical phase. Read `docs/visions.md` only for design intent.

## Task routes

### Build, presets, or source modes

- Discover: `rg -n "BUCLE_(ENABLED_LANGS|LANG_.*_SOURCE)|clang-cl-release" CMakeLists.txt CMakePresets.json`
- Inspect: `CMakeLists.txt`, `CMakePresets.json`, and `.vscode/launch.json`.

### CLI behavior

- Discover: `rg -n "<command-or-option>" src/tools/bucle src/cli docs/cli`
- Inspect: the matching command implementation, CLI documentation, and test.

### Generation or submit

- Discover: `rg -n "<artifact-or-option>" src/gen src/tools/bucle/commands languages/<lang>`
- Inspect: the canonical grammar/JSON input, emitter or template, manifest
  records, and `generated_files.json` as applicable.

### Grammar or source syntax

- Discover: `rg -n "<syntax>" languages/<lang>/grammar tests/<lang>`
- Inspect: the matching `.bgsyn` rule and representative active parser or
  compile case.

### AST

- Discover: `rg -n '"<NodeName>|<field>' languages/<lang>/ast/<lang>_ast.json tests/<lang>`
- Inspect: the AST JSON contract. Treat stable/generated C++ declarations as
  output evidence, not the authority.

### Semantics

- Discover: `rg -n "<feature-or-error>" languages/<lang>/sem tests/<lang>`
- Inspect: semantic JSON, referenced hook/pass implementation, and active
  success or expected-error cases.

### Lowering

- Discover: `rg -n "<node-or-op>" languages/<lang>/lowering src/compiler/dyn-lower src/gen tests/<lang>`
- Inspect: lowering JSON; the Tier-A/B core op or Tier-C language op; validator,
  dynamic dispatcher, generated emitter path; and a representative case.

### Runtime

- Discover: `rg -n "<helper-or-feature>" languages/<lang>/lowering/src src/compiler/backend/runtime tests/<lang>`
- Inspect: the language/core materializer, lowering caller, and active
  executable case.

### BIR, LLVM, or backend

- Discover: `rg -n "<type-or-op>" src/compiler/bir src/compiler/lowering src/compiler/backend tests`
- Inspect: the producer, verifier/emitter, and narrowest applicable golden or
  harness case.

### Language experiment

- Read: `docs/languages/<lang>/overview/language_ai_guide.md`
- Then: copy the nearest accepted snippet into `local/playground/<lang>/` and
  direct every emitted artifact to `local/` or `out/`.

### Tests or current feature support

- Discover: `rg -n "<feature>" tests/<lang> languages/<lang>`
- Inspect: harness discovery and marker logic, then representative active cases.
  Do not infer support from directory names or documentation prose alone.

### Architecture or design

- Discover: `rg -n "<decision>" docs/visions.md docs/references docs/todo.md`
- Inspect: only the matching rationale and current source boundaries. Present a
  decision gate before implementation.

## Placeholder substitution

- `<lang>`: `pascalli`, `bubas`, or `buchar`.
- `<prompt term>`: the most distinctive name or phrase from the request.
- `<command-or-option>` and `<artifact-or-option>`: the exact CLI spelling.
- `<syntax>` and `<feature-or-error>`: a keyword, diagnostic fragment, runtime
  name, or representative source spelling.
- `<NodeName>`, `<field>`, `<node-or-op>`, and `<type-or-op>`: the exact or
  suspected implementation identifier; retain the `|` when searching either
  alternative.
- `<decision>`: the architectural concept, contract, or phase name.

Prefer `rg --files` when the relevant filename is unknown. If a prompt spans
several routes, start with the earliest affected compiler layer and add only
the downstream routes needed to implement and validate it. Inspect no more than
the matching files until evidence requires widening the search.

## Current-state evidence order

1. Active harness cases and harness discovery/marker logic.
2. Canonical grammar and language JSON contracts.
3. Handwritten semantic, lowering, runtime, CLI, generator, and core source.
4. Generated stable/development files as output or diagnostic evidence.
5. Documentation summaries.

File presence alone does not prove a feature is executable. A successful active
case is stronger evidence than prose; an error case proves rejection behavior.

## Validation routes

```powershell
python tests/harness/python/test.py pascalli sem
python tests/harness/python/test.py bubas frontend
python tests/harness/python/test.py bubas compile
python tests/buchar/harness/run_compile.py
```

Use the harness's documented filter for a single case before a full run. Dynamic
and hardcoded results must remain equivalent, but PASCALLI compares sem/BIR/LLVM
IR/stdout while BUBAS and BUCHAR compare their harness-specific observations.

Only release presets are permitted. Experimental inputs belong under
`local/playground/`; emitted artifacts belong under `local/` or `out/`.
