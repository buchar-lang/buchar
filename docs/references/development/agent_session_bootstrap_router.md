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

### Symbolic VM (BUCHAR `@` operators)

For `@<name>[<params>](<operands>)` — `@d`, `@simplify`, and the deferred
operators — and for `let f(x) = <expr>;` symbolic declarations.

- Discover: `rg -n "<op-or-hook>" languages/buchar/sem/src/symbolic_*.cpp languages/buchar/sem/buchar_sem.json tests/buchar/sem`
- Locate the core: `rg --files languages/buchar/sem | rg symbolic`
- Inspect, in this order:
  1. `languages/buchar/sem/src/symbolic_ops.cpp` — the operator signature table
     (parameter slots, binder/range rules, repeatability, operand arity). The
     frontend holds no operator meaning: one generic grammar form in
     `languages/buchar/grammar/modules/buchar_symbolic.bgsyn` produces
     `SymbolicASTNode` / `SymbolicParamASTNode`, so adding an operator is a row
     here plus its VM evaluation — never a lexer, grammar, AST, or
     regeneration change.
  2. `symbolic_term.cpp` / `symbolic_pass.cpp` — the VM term representation and
     the `symbolic-eliminate` bridge pass that rewrites every `@` node into
     ordinary AST before the semantic passes.
  3. `symbolic_validate.cpp` — signature-conformance diagnostics, reached
     through the `symbolic_op_check` rule in `languages/buchar/sem/buchar_sem.json`.
  4. A representative active case under `tests/buchar/sem/t45*`–`t46*`
     (`t450`–`t454` are expected-error, `t455`–`t463` accepted).

- Registration is hand-synced in two places: the `symbolic-eliminate` entry in
  `languages/buchar/sem/buchar_sem.json` (dynamic) and the pass plan in
  `languages/buchar/interface/src/buchar_control_panel.cpp` (hardcoded).
  Editing one only is a parity defect.
- Invariant: no `@` node may reach BIR. `symbolic_op_check` is an internal-error
  backstop and `languages/buchar/lowering/src/lower_ops.cpp` hard-errors on a
  surviving node; neither is a place to add operator behavior.
- Background only when the prompt needs intent: `language_contract.md` §7
  (Symbolic Expressions) and §8 (Symbolic VM Pipeline) under
  `docs/languages/buchar/`.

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
- `<op-or-hook>`: the symbolic operator spelling without `@` (`d`, `simplify`,
  `integrate`), a parameter or binder name, or the hook identifier.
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
