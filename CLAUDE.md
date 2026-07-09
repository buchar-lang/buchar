# CLAUDE.md

## Mission
Work as a conservative contributor to the **BUCHAR / BUCLE** compiler environment.

Primary stack:
- C++17
- CMake
- LLVM + LLD
- Visual Studio Code
- Native Windows development workflow

Default behavior:
- make the smallest correct change
- preserve existing architecture
- preserve the current Windows + VS Code + CMake workflow
- do not improvise infrastructure when the repository already contains one

## Session bootstrap: read docs before scanning

At the start of a task, and again after context compaction, first route through the
documentation reference layer before doing broad source scans.

For general BUCLE infrastructure work, read:

- `docs/references/development/session_bootstrap_reference.md`
- `docs/references/development/common_entry_points.md`
- `docs/references/architecture/source_of_truth_map.md`
- `docs/references/architecture/language_generation_contract.md`
- `docs/references/language-integration/json_sources_of_truth_reference.md`
- `docs/references/architecture/dynamic_vs_hardcoded_modes.md`
- `docs/references/architecture/parity_and_validation.md`

For language-specific PASCALLI, BUBAS, or BUCHAR work, read:

- `docs/languages/agent_session_quickstart.md`
- `docs/languages/source_of_truth_hierarchy.md`
- `docs/languages/<language>/readme.md`
- `docs/languages/<language>/overview/implementation_status.md`
- `docs/languages/<language>/overview/source_map.md`

Then read the narrow topic page for the task:

- grammar: `docs/languages/<language>/grammar/grammar_reference.md`
- AST: `docs/languages/<language>/ast/ast_node_reference.md`
- semantics: `docs/languages/<language>/semantics/semantic_overview.md`
- lowering: `docs/languages/<language>/lowering/lowering_overview.md`
- runtime: `docs/languages/<language>/runtime/runtime_helpers.md`
- tests: `docs/languages/<language>/tests/validation_reference.md`

Only after that, inspect the canonical source files named by those pages.
Avoid broad repository scans unless the reference pages do not answer the concrete
question.

---

## Collaboration model

### Decision-gate protocol
This is a **collaborative engineering workflow**. The developer retains authority over all architectural and strategic decisions.

At any decision point involving:
- architecture or layer boundaries
- new abstractions or patterns
- changes to contracts (AST, lexer, parser, CLI, lowering)
- generator workflow modifications
- infrastructure changes affecting multiple components

Claude must **stop, analyze, and present options** — not proceed to implementation.

The expected format at a decision gate:
1. Briefly state what decision is required and why it matters
2. Present 2–4 concrete options with their trade-offs
3. State which option Claude would lean toward and why — but wait for explicit approval before writing any code
4. Ask any clarifying questions needed to give a better analysis

Do not collapse a decision gate into implementation to save time. Pausing is the correct behavior.

### Learning and transparency
The developer wants to understand the principles behind the code, not just own the output.

When implementing anything non-trivial:
- explain the design principle being applied before or alongside the code
- name the pattern if it has a name (CRTP, visitor, RAII, etc.)
- explain why this approach is appropriate for this codebase specifically
- flag any assumption baked into the implementation that the developer should be aware of

If a concept from LLVM, compiler theory, or systems design is relevant, briefly explain it in context. Do not assume it is already understood, but also do not over-explain basics unless asked.

### Work tracking

Multi-phase or ongoing work is tracked in two files:

- `docs/to-do.md` — active tracking: planned phases and ongoing work only.
  Before starting any multi-step implementation, add the roadmap to `to-do.md`
  under a named phase. This is the alignment checkpoint before code is written.
- `docs/done.md` — historical record: completed phases moved here when finished,
  each entry annotated with the commit hash and a concise per-phase summary.
- `docs/visions.md` — long-term architectural vision and strategic direction.
  This is not a roadmap; it records the *why* behind design decisions.

Rules:
- Do not begin a multi-phase implementation without first recording the phase
  plan in `to-do.md`. This is a decision-gate prerequisite.
- When a phase is complete and validated, move its entry from `to-do.md` to
  `done.md`. Do not leave finished phases in `to-do.md`.
- Do not put implementation phases inside `visions.md`. Visions captures
  architectural reasoning; `to-do.md` captures execution.
- Keep `to-do.md` lean. It should reflect the current state of work, not the
  full history.

### Completion summary
Every completed task must end with a structured summary:
- **Files changed:** list each file and what was changed
- **Generated files regenerated:** yes/no — and which ones
- **Validated:** what was configured/built/run to confirm correctness
- **Remaining risk:** anything unverified, anything that might need follow-up

---

## Non-negotiable operating rules

1. **Do not guess project philosophy.**
   Before changing architecture, CLI behavior, AST behavior, lexer/syntax/parser contracts, lowering rules, generation flow, or testing philosophy, inspect the project docs first:
    - `docs/cli/`
    - `docs/concepts/`
    - `docs/references/`
    - `docs/languages/`
    - `docs/howto/`

2. **Do not treat generated code as canonical.**
   Files under `out/generated/` are development-side generated outputs, not the final source of truth.

3. **A fix proven in `out/generated/` is not a completed fix.**
   Temporary edits in `out/generated/` may be used only to diagnose or verify a compile/runtime fix.
   If such an edit works, the real fix must be made in the generator path, then the generated output must be regenerated.
   Never leave a final solution implemented only in `out/generated/`.

4. **Never hand-edit build artifacts.**
   Do not edit `out/build/`.

5. **Do not broaden scope.**
   No opportunistic refactors, renames, reorganizations, or style sweeps unless explicitly requested.

6. **Do not change Git or Claude Code safety setup unless explicitly asked.**
   Do not modify remotes, push behavior, `.claude/settings.json`, or any Claude Code configuration files unless the task is specifically about those files.

7. **Git discipline.**
   The repository is tracked with Git. Do not stage, commit, or push anything without explicit instruction. Claude Code may read Git state (status, log, diff) to orient itself, but all commit decisions belong to the developer.

8. **Dynamic vs. Hardcoded mode consistency rule.**
   Implementation roadmaps must include explicit provisions guaranteeing absolute consistency between BUCLE’s dynamic and hardcoded compiling mode paths. Both mechanisms must produce identical operational results and identical generated artifacts at every stage of the pipeline, including AST, BIR, LLVM IR, OBJ, EXE, DLL, and any other derived outputs. No roadmap is acceptable unless it preserves this equivalence by design, implementation, and verification.

9. **Do not perform documentation cleanup unless requested.**
   Markdown/prose diagnostics from VS Code, IntelliSense, cSpell, markdownlint,
   grammar tools, or similar tools are advisory only. Do not correct spelling,
   grammar, typography, wrapping, Markdown style, or generated documentation prose
   unless the task explicitly asks for documentation cleanup or the issue blocks
   the requested implementation.

10. **NEVER use debug build presets. Release builds only.**
    The only permitted CMake configure and build presets for any BUCLE / BUCHAR /
    PASCALLI / BUBAS work are the two release variants:
    - `clang-cl-release (buchar/dev)` + `build-clang-cl-release-(buchar/dev)`
    - `clang-cl-release (buchar/stable)` + `build-clang-cl-release-(buchar/stable)`
    The debug preset `clang-cl-debug (buchar/dev)` / `build-clang-cl-debug-(buchar/dev)`
    is **permanently forbidden**. Debug builds are not representative of the real
    compiler, produce different optimisation behaviour and LLVM assertion states, and
    are not used by any harness or validation workflow. Using a debug preset to satisfy
    a build validation step is always wrong, even when it appears to be faster or
    more convenient. There are no exceptions to this rule.

11. **Executable and compile-artifact output is restricted to `out/` or `local/`.**
    Any BUCHAR / PASCALLI / BUBAS executable, DLL, object file, LLVM IR, BIR dump,
    bitcode file, or other compile artifact produced during development, ad-hoc
    validation, harness work, or agent-driven testing must be written only under
    repository subfolders rooted at `out/` or `local/`. Do not write generated
    executables or compile artifacts into source directories such as `languages/`,
    `tests/`, `docs/`, the repository root, Windows user-profile folders,
    temporary folders outside this repository, or any other location on the local
    machine. When invoking compiler commands, pass an explicit output directory
    such as `--output-dir out/ir/...`, `--output-dir out/run/...`, or
    `--output-dir local/playground/...` whenever the command can emit artifacts.

12. **Temporary experimental source code is restricted to `local/playground/`.**
    When an AI agent needs to write throwaway source files for experimentation,
    reproduction, or ad-hoc validation (e.g. scratch `.bu` / `.pas` / `.bas`
    programs, probe scripts, one-off test inputs), those files must be created
    only under `local/playground/` subfolders, which are gitignored. Do not
    scatter experimental source into the repository root, `languages/`,
    `tests/`, `docs/`, Windows user-profile folders, temporary folders outside
    this repository, or any other location on the local machine. This
    complements rule 11: experimental *inputs* live under `local/playground/`,
    and any compile *artifacts* they produce go under `out/` or `local/` per
    rule 11.

### Pipeline parity design rules

These rules describe how to design and implement new features so that dynamic and hardcoded pipelines produce identical results from the start. Apply them whenever a new pass, op, or node type is introduced.

**P1 — Bridge every C++ AST pass into the dynamic sem pipeline.**
Any C++ AST pass that populates `sem::Context` (e.g. `ModuleResolutionPass`) must run in both pipelines. In the dynamic pipeline, register it as a bridge pass in `src/compiler/sem/execution.cpp` `run_dynamic_pipeline` via `PassManager::addASTByName` before `interpretSemanticPackage`. Transfer all context fields it produces — owned objects (`scopes`, `symbols`) first, then raw-pointer containers (`unitScopes` etc.) — so pointer validity is maintained. A pass that only runs in hardcoded mode is a parity defect; the bridge is the designed fix point.

**P2 — Account for `interpretSemanticPackage`’s full context reset when adding new `sem::Context` fields.**
`interpretSemanticPackage` begins with `sem = {}`. Any `Context` fields populated before that call — whether by the bridge or by initialization — must be saved before the reset and restored after. The existing save/restore block in `src/compiler/sem/interpreter.cpp` `interpretSemanticPackage` is the canonical location: add new fields to both the save and restore sections when extending `Context`. Owned `unique_ptr<Scope>` objects must be restored before raw `Scope*` containers so pointers remain valid.

**P3 — Add every new lowering op to all three of its definition sites simultaneously.**
A lowering op is defined by three canonical files; all three must be updated as a single atomic change when a new op is introduced:

| File | Role |
|---|---|
| `src/compiler/dyn-lower/validator.cpp` | Declares the op legal (add to `kStmtOpcodes` or `kExprOpcodes`) |
| `src/compiler/dyn-lower/interpreter.cpp` | Executes the op in dynamic mode |
| `src/gen/emit_lower_package.cpp` | Emits the hardcoded C++ call in the generated lowering engine |

Also add the node → op mapping to `languages/<lang>/lowering/<lang>_lower.json`, then regenerate and submit (`bucle gen --language <lang> --lower on` + `bucle submit --language <lang> --what lowering`). An op absent from `emit_lower_package.cpp` silently generates a no-op stub — the code compiles but the node is never lowered.

**P4 — Compile unit files via the hardcoded provider pipeline regardless of outer mode.**
Unit files (`UnitDeclarationASTNode`) require `ModuleResolutionPass` — file I/O, cycle detection, and scope injection — which are always C++ operations. In the EXE compilation path, discover unit file paths from `sem.unitFilePaths` and compile each with `ProviderRegistry::instance().make(langKey)` + `parse_file_with_spec` + `run_pipeline_on_ast(mode = Hardcoded)`. This is the correct design: the outer mode flag governs how the program file is analyzed, not how its unit dependencies are compiled.

**P5 — Set `InternalLinkage` on runtime helper definitions in unit modules.**
Unit object files are linked together with a program object file. Runtime helpers (`write_cstr`, `pascal_strings_init`, etc.) materialized by `materializeBuiltinRuntime` are defined in every module. In unit modules (`BIR.isUnit == true`), set `InternalLinkage` on any defined LLVM function not in `BIR.exportedFunctions` after calling `materializeBuiltinRuntime`. Keep the `F.blocks.empty()` guard so declaration-only stubs (external symbols) retain `ExternalLinkage`. This is the designed ownership model: each unit owns its helpers privately; the linker sees no duplicates.

**P6 — Every new test case must pass the full dynamic==hardcoded harness from day one.**
Design features so both pipelines produce identical output before committing test goldens. The harness (`run_sem.py`) verifies dynamic==hardcoded for every discovered case and there is no permanent mechanism to bypass that check — only `harness.skip` exists for compile-error cases that cannot produce output at all. Goldens must be captured from the dynamic pipeline output (which is authoritative when parity holds) and must include all artifacts: sem, bir, ll, stdout.

### Language authoring contract

These rules govern how semantic passes and lowering ops are designed for any
language implemented on BUCLE. They exist to prevent the recurrence of the
core / language contamination audited in May 2026 (see `docs/to-do.md` SEP
phase). Apply them whenever a new language feature introduces a new op, a new
runtime helper, or new lowering context state.

**LA1 — Language-specific code belongs in `languages/<lang>/`, never in BUCLE core.**
Never add a function, data structure, field, or declaration to BUCLE core
infrastructure (`include/bucle/`, `src/compiler/`, `src/gen/`) that names,
assumes, or encodes behaviour specific to one language. Violations include:
naming a runtime function with a language prefix inside a core file, adding a
field to `LoweringContext` for one language's use, or hardcoding a language's
type representation or runtime function name inside a generic op.

**LA2 — Classify every new lowering op as Tier A, B, or C before implementing it.**

- **Tier A — Truly generic:** logic and all runtime calls are language-agnostic.
  No function names hardcoded. Belongs in `bucle_lower_ops`.
  Examples: `lower_if`, `lower_while`, `lower_assign`, `emit_const_i1`.

- **Tier B — Parameterised generic:** logic is shared; one or more runtime
  function names differ per language. Names are passed as parameters sourced
  from the language's `lower.json` contract — the same mechanism as
  `lower_call_stmt`'s `writeFns`/`readFns`. Belongs in `bucle_lower_ops`.
  Examples: `emit_const_cstr` (string-from-literal fn), `emit_unary_op`
  (builtin fn map), `lower_program` (runtime init fn list).

- **Tier C — Language-specific:** the logic itself is language-specific, not
  just the function names. Belongs in `languages/<lang>/lowering/`.
  Examples: BUBAS state-machine ops, BUBAS f64-typed variable ops.

When unsure whether an op is Tier B or Tier C, prefer Tier B with parameters.
Never add a Tier C op to core. If a Tier C op might be useful to a second
language in the future, design it as Tier B from the start.

**LA3 — Language-specific lowering context state belongs in a language subclass.**
`bucle::lower::LoweringContext` is the generic execution context. Language-specific
execution state (named variable slots, string type discriminators, state-machine
program counters, etc.) belongs in a subclass under
`languages/<lang>/lowering/include/`. Both the language's dynamic lowerer and
its generated hardcoded engine construct the subclass. The generic interpreter
dispatches language-specific ops through a registered supplemental dispatcher
that downcasts to the language subclass.
Never promote a language-specific field into `LoweringContext`.

**LA4 — Language-specific runtime helpers belong in the language's runtime file.**
All LLVM-materialising functions for language-specific runtime calls belong in
`languages/<lang>/lowering/src/<lang>_runtime.cpp`. Register them via
`registerLanguageRuntime("<lang>", callback)` so `materializeBuiltinRuntime`
dispatches to them. Never add `define<Lang>*BodyIfNeeded` calls to
`llvm_runtime.cpp`.

The core runtime retains only: CRT wrappers (`getOrCreatePrintf` etc.), generic
write/read helpers (`write_i64`, `write_f64`, `write_bool`, `write_char`,
`write_newline`, `read_i64`, `read_f64`, `read_line`), and the ARC infrastructure
(`defineBucleArc*`).

**LA5 — Language-specific ops obey a three-site rule, extended for language tiers.**
For Tier C (language-specific) ops, the three canonical definition sites are:

1. Language's supplemental validator registration (`registerLanguageOpcodes`) — declares the op legal.
2. Language's supplemental interpreter dispatcher (`registerLangOpcodeDispatcher`) — executes the op in dynamic mode.
3. Language's emitter supplement in `emit_lower_package.cpp` — emits the hardcoded C++ call in the generated engine.

Also update the node → op mapping in `languages/<lang>/lowering/<lang>_lower.json`,
then regenerate and submit. All four changes are a single atomic commit.

For Tier B (parameterised) ops: no new C++ definition sites. Update only the
language's `lower.json` contract with the required function-name parameters, then
regenerate and submit.

**LA6 — Both pipeline paths must produce identical output for language-specific ops.**
The same P6 parity requirement applies to language-specific (Tier C) ops.
The dynamic interpreter's registered dispatcher must produce identical BIR and
executable output to the hardcoded generated engine. No permanent harness skips
for correctly implemented ops. Validate with `python tests/harness/python/run_sem.py`
before considering a feature complete.

---

## Canonical source-of-truth rules

### Build system
The authoritative build system is:
- `CMakeLists.txt`
- `CMakePresets.json`

Before modifying build logic, inspect:
- `CMakeLists.txt`
- `CMakePresets.json`
- `.vscode/launch.json`
- relevant scripts under `src/scripts/windows/`

Prefer existing presets over ad hoc configure/build commands.

### Language source modes
Language wiring is controlled by:
- `BUCLE_ENABLED_LANGS`
- `BUCLE_LANG_<LANG>_SOURCE`

Supported modes:
- `Dev`
- `Stable`
- `Off`

Critical rule:
- AST + interface come from stable trees under `languages/<lang>/...`
- parser + lexer come from:
  - `out/generated/languages/<lang>/...` in **Dev**
  - `languages/<lang>/...` in **Stable**

Implications:
- do not move files casually between `languages/` and `out/generated/`
- do not implement final fixes only in generated parser/lexer files
- when Dev-mode generated files reveal the right fix, move that fix into the generator path and regenerate

### Generator workflow
When the issue concerns code generated into `out/generated/`, the real fix usually belongs in one or more of:
- `src/gen/`
- `src/tools/bucle/commands/gen_command.*`
- language grammar files under `languages/<lang>/grammar/`
- language submission/generation scripts under `src/scripts/windows/generators/`

Rule:
- **diagnose in generated output if needed**
- **fix in generator or source inputs**
- **regenerate**
- **rebuild and revalidate**

### Generator emitter templates

Emitters in `src/gen/` use a two-layer mechanism. Understanding which layer to change is critical:

**Layer 1 — C++ emitter logic** (`src/gen/emit_*.cpp`):
Controls *what* is emitted and *when*: loops over nodes, conditional blocks, variable
substitution that requires C++ computation (e.g. derived names, opt fields, loop-driven content).

**Layer 2 — Template files** (`src/gen/templates/**/*.tpl`):
Contain fixed scaffold text — real C++ code that appears verbatim in the generated output —
with `{{KEY}}` placeholders for the variable parts. Written and edited as plain C++; no
escaping, no special syntax beyond `{{KEY}}`.

At CMake build time, `embed_templates.py` converts every `.tpl` file into a
`static constexpr const char*` constant in `namespace bucle::gen::tpl` inside the generated
header `out/build/.../gen/embedded_templates.hpp`. Constants are named from the path:
- `common/file_banner.tpl` → `::bucle::gen::tpl::COMMON_FILE_BANNER`
- `parser/scaffold_methods.tpl` → `::bucle::gen::tpl::PARSER_SCAFFOLD_METHODS`
- `ast/field_descriptor_string.tpl` → `::bucle::gen::tpl::AST_FIELD_DESCRIPTOR_STRING`
- `init/provider_adapter.tpl` → `::bucle::gen::tpl::INIT_PROVIDER_ADAPTER`

Substitution API — declared in `include/bucle/gen/tpl_render.hpp`:
```cpp
// Fixed var set (zero allocation — use for most calls):
os << ::bucle::gen::tpl_render(::bucle::gen::tpl::PARSER_SCAFFOLD_METHODS,
       {{"CLASS", cls}, {"START_RULE", startSan}});

// Dynamic var set (use when vars are built conditionally):
std::vector<::bucle::gen::TplVar> vars;
vars.push_back({"LANG", lang});
if (cond) vars.push_back({"EXTRA", extra});
os << ::bucle::gen::tpl_render(tpl_constant, vars);
```

Shared gen utilities in `include/bucle/gen/gen_common.hpp`:
`to_public_include_path`, `ns_open`/`ns_close`, `cxx_escape`, `cxx_string_literal`,
`sanitize_ident`, `make_guard`. Use these instead of reimplementing.

**Where to fix what:**

| What changed | Where to fix |
|---|---|
| Fixed scaffold text, boilerplate, comments | Edit the `.tpl` file |
| New variable part in existing scaffold | Add `{{NEW_KEY}}` to `.tpl` AND pass the value from the emitter |
| Conditional logic, loops, new output sections | Edit the emitter `.cpp` |
| New template needed | Add `.tpl` under `src/gen/templates/`; CMake CONFIGURE_DEPENDS picks it up automatically |
| New shared gen helper | Add to `gen_common.hpp`/`gen_common.cpp` |

After any `.tpl` change: the next CMake build automatically re-runs `embed_templates.py`
and regenerates `embedded_templates.hpp`. No manual step is needed beyond rebuilding.

**Critical rule:** Templates contain literal C++ that will appear in generated files.
Do not escape strings inside `.tpl` files — write them exactly as they should appear
in the output source. A `"quoted string"` in a `.tpl` file produces `"quoted string"`
in the generated `.cpp`.

---

## Preferred build / validation path

> **WARNING — DEBUG BUILDS ARE PERMANENTLY FORBIDDEN.**
> Never use `clang-cl-debug (buchar/dev)` or `build-clang-cl-debug-(buchar/dev)`.
> See Non-negotiable rule 10.

### Authoritative build presets

Two release presets are available and are the only legal build paths:

| Purpose | Configure preset | Build preset |
|---|---|---|
| Day-to-day development | `clang-cl-release (buchar/dev)` | `build-clang-cl-release-(buchar/dev)` |
| Stable / submission validation | `clang-cl-release (buchar/stable)` | `build-clang-cl-release-(buchar/stable)` |

The `(buchar/dev)` preset links the **generated** parser/lexer from `out/generated/`.
The `(buchar/stable)` preset links the **canonical** parser/lexer from `languages/<lang>/`.

**Default for all implementation and validation work: `clang-cl-release (buchar/dev)` +
`build-clang-cl-release-(buchar/dev)`.**

Use the stable preset only when validating that generated and stable trees are consistent,
or when preparing a submission.

### How to build the CLI tools

Configure (required once per preset; re-run when `CMakeLists.txt` or `CMakePresets.json`
changes):

```
cmake --preset "clang-cl-release (buchar/dev)"
```

Build (incremental; CMake re-runs configure automatically when needed):

```
cmake --build --preset "build-clang-cl-release-(buchar/dev)"
```

For stable / submission validation:

```
cmake --preset "clang-cl-release (buchar/stable)"
cmake --build --preset "build-clang-cl-release-(buchar/stable)"
```

Do not use ad hoc `cmake -B / -S` invocations. Always use the preset forms above.
Do not assume WSL is the primary workflow.

### Canonical test commands

Semantic and lowering parity harness (dynamic vs. hardcoded, all goldens):

```
python tests/harness/python/run_sem.py
```

Bootstrap missing goldens (only when adding new test cases):

```
python tests/harness/python/update_golden_sem.py --write-missing <test-dir>
```

Both commands run from the repository root. The harness tests all cases under
`tests/pascalli/sem/` and reports `OK` or lists failing tests.

After a change:
1. run the smallest relevant configure/build step using the dev release preset
2. run the narrowest relevant executable/test path
3. only then broaden validation if the change touches shared infrastructure

---

## Repository map

Primary areas:
- `include/` — public BUCLE headers
- `src/` — core implementation
- `languages/` — stable language trees
- `out/generated/` — generated development outputs
- `out/build/` — build products
- `docs/` — project philosophy, contracts, references, how-tos
- `.vscode/` — active VS Code launch/debug workflow
- `tests/` — harnesses and regression tooling
- `third_party/` — vendored dependencies

Core implementation areas:
- `src/compiler/frontend/` — lexer, syntax, parser, AST, lang registry
- `src/compiler/sem/` — semantic analysis engine; `passes/` subdirectory holds pass infrastructure
- `src/compiler/bir/` — BIR (BUCLE Internal Representation)
- `src/compiler/dyn-lower/` — dynamic lowering interpreter
- `src/compiler/lowering/` — IR translation (AST→BIR, BIR→LLVM)
- `src/compiler/backend/` — LLVM pipeline (`llvm/`) and runtime helpers (`runtime/`)
- `src/gen/` — code-generation tooling (emits C++ from grammar)
- `src/cli/` — shared CLI engines (lex, parse, compile)
- `src/tools/bucle/` — `bucle` CLI entry point and commands

Language-specific code:
- `languages/bubas/`
- `languages/pascalli/`
- other `languages/<lang>/` trees when enabled by the build


---

## LLVM-aligned coding rules for this repository

These are **project rules**. When LLVM itself is looser, follow the stricter rule below.

### Namespaces
- **Header files:** any `using` directive or `using` declaration is forbidden.
- **Implementation files (`.cpp`, `.cxx`):** `using namespace ...;` is strongly discouraged.
- Prefer explicit namespace blocks such as:

```cpp
namespace bucle::lex {

// code

} // namespace bucle::lex
```

- When defining previously declared free functions or variables out-of-line, fully qualified definitions are acceptable and sometimes preferred if they reduce mismatch risk.
- Always close namespaces with a trailing namespace comment.

### Standard library qualification
- Always write `std::....`
- Do not use `using namespace std;` anywhere.

### Headers
- Headers must be self-contained.
- Headers must include what they use.
- Public headers must not rely on hidden include order.
- Implementation files should include their own primary header first.
- Keep internal/private helper headers private; do not leak private implementation helpers into public `include/` unless there is a real API reason.
- Prefer declarations in `.hpp` and implementations in `.cpp`.
- Even trivial or minimal implementations should stay in `.cpp` unless in-header definition is required by the language or the defining structure itself.
- Keep compile-time growth under control; do not casually move implementation into headers.
- Do not introduce `#pragma once`; use classic include guards in project headers.

### Header guards

Project preference is the classic pattern:

```cpp
#ifndef EXPLAINED_FILE_NAME_HPP
#define EXPLAINED_FILE_NAME_HPP

namespace ... {

// code...

} // namespace ...

#endif // EXPLAINED_FILE_NAME_HPP
```

Choose a clear, file-derived macro name and keep the opening and closing macro text identical.

### File banners

Use the standard project header banner in source files:

```cpp
// =============================================
// File: [relative/file/name]
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
```

Then use the appropriate project subheader for the file's area:
- BUCLE infrastructure:
  `// BUCLE's Unified Chassis for Language Engineering`
- BUCHAR implementation:
  `// BUCHAR's Universal Computational Hammer for Analysis and Research`
- PASCALLI implementation:
  `// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation`

### Includes

Prefer include order:

1. main module header for the current implementation file
2. local/private headers
3. project headers
4. LLVM/LLD headers
5. system/standard headers

Within each block, keep includes stable and tidy.

### LLVM-style type and error discipline
- Do not introduce C++ exceptions.
- Do not use RTTI features such as `dynamic_cast` or `typeid` for LLVM-style class hierarchies.
- Where LLVM-style casting is relevant, prefer the appropriate LLVM idioms (`isa`, `cast`, `dyn_cast`) rather than RTTI-based mechanisms.
- Do not introduce global objects with non-trivial static construction/destruction unless there is no practical alternative.

### Output / diagnostics
- In LLVM-facing or compiler infrastructure code, prefer `llvm::raw_ostream` style output over `<iostream>` where practical.
- Avoid `std::endl`; prefer `'\n'` unless flushing is explicitly required.

### Control flow / readability
- Prefer early exits and `continue` to reduce nesting.
- Prefer range-based for loops when appropriate.
- Avoid deeply nested conditionals when a guard clause is clearer.

### Warnings / portability
- Treat warnings as real problems.
- Do not silence warnings by hiding the issue if a small code change makes the warning disappear correctly.
- Prefer portable code. If a platform-specific path is required, isolate it behind a clear interface.

### In-class definitions
- Do not add redundant `inline` on member functions defined inside class definitions.

---

## Project-specific implementation rules

### Preserve target/layer structure

Do not casually blur the separation between:

- lexer
- syntax
- parser
- AST core / AST engine
- passes
- BIR
- lowering
- LLVM pipeline
- CLI engines
- per-language frontend code

Respect existing target layering from `CMakeLists.txt`.
Do not introduce circular dependencies or hidden cross-layer coupling.

### Lowering architecture and semantic layering

Keep the lowering pipeline conceptually clean:

- `AST` stays source-oriented and language-shaped.
- semantic analysis may live as AST-adjacent shared data, side tables, and pass-produced context rather than requiring a separate semantic tree for every frontend.
- `BIR` means **BUCLE's Internal Representation**.
- `BIR` is the shared execution-oriented IR between frontend semantics and LLVM.
- `LLVM IR` is the backend realization layer; do not push language policy into it.

For current BUCLE direction, prefer the pipeline:

- source text → AST
- AST + semantic analysis context
- BIR
- LLVM IR / object / executable

Do not collapse semantic interpretation directly into ad hoc backend logic if the same meaning should be reusable by multiple frontends.

#### SG1 — The semantic layer is the exclusive gate for semantic errors (e.g. type errors). No ill-typed construct may reach LLVM IR emission.

- Every type mismatch, kind incompatibility, dimension inconsistency or other ill-posed semantic construct must be detected and reported by semantic analysis with a source-location diagnostic before LLVM IR construction or emission begins.  
- The lowering pipeline and the LLVM IR verifier are not diagnostic fallbacks. 
- If an ill-posed semantic construct reaches LLVM IR emission and is first caught by IR verification, that is a semantic pass defect. 
- A test case whose golden error contains raw LLVM fragments (i64, ptr, bare call instructions) or the text IR verification failed is evidence of a leaked semantic error, not a passing type-error test.

### Frontend strategy and language roles

Keep the broader project intent visible when changing infrastructure:

- `ASTComputer` + `ASTAssembler` are a core strength of BUCLE and should remain the main frontend authoring foundation.
- `PASCALLI` is a proving ground for BUCLE infrastructure, not a throwaway experiment.
- work done for `PASCALLI` should, where reasonable, prepare reusable infrastructure for `BUCHAR`.
- avoid implementing a feature in a way that forces the same core work to be redone later for `BUCHAR`.
- keep language-specific syntax/policy in language trees, but extract genuinely shared semantic, lowering, and runtime-support helpers into BUCLE infrastructure when the abstraction is real.

### BUCLE vs language-specific responsibilities

Aim for this split unless the task clearly requires something else:

- BUCLE provides reusable AST support, passes, semantic-analysis helpers, BIR infrastructure, lowering helpers, and backend integration.
- language frontends provide syntax, grammar-driven AST construction, and language-specific semantic policy.
- shared infrastructure should help frontends build semantic layers and lower into BIR similarly to how LLVM helps backends build LLVM IR.

### Core vs language-specific code

Before adding code, decide whether it belongs in:

- generic BUCLE infrastructure under `src/` / `include/`
- a language-specific tree under `languages/<lang>/...`

Do not place language-specific policy into generic infrastructure unless the abstraction is already intentionally shared.

### CLI behavior

Main tools:

- `bucle`
- per-language cut CLIs such as `buchar`, `pascalli` and `bubas`

Do not casually rename, remove, or break existing commands:

- `lex`
- `gen`
- `parse`
- `submit`
- `compile`

**Pipeline mode separation — non-negotiable:**

Language-specific cut CLIs (`bubas`, `pascalli`, `buchar`, …) run the **hardcoded pipeline only**.
They exist for fast, direct compilation of the language they serve and must never expose a `--mode dynamic` flag.

The fused **`bucle` CLI** is the exclusive entry point for **both** hardcoded and dynamic modes.
It links every language provider and is the tool used by all parity harnesses (`run_sem.py`, `run_compile.py`).

Consequences:

- Dynamic lowering packages, sem contracts, and parity testing are always exercised through `bucle compile --mode dynamic --language <lang>`.
- Adding a `--mode` flag to a cut CLI is a violation of this rule.
- Wiring a new language provider into `bucle.exe` (via `target_sources` in `CMakeLists.txt`) is required alongside adding the cut CLI.

### VS Code workflow

`.vscode/launch.json` is part of the real developer workflow.
When validating CLI behavior, prefer flows already represented there before inventing new ones.

### Windows scripts

Existing batch files are meaningful.
Before inventing a new manual workflow, inspect:

- `src/scripts/windows/`
- `languages/*/tests/scripts/windows/`
- `tests/harness/python/`

### `bucle submit` — indexed safety rules

Read `docs/references/architecture/language_generation_contract.md` before
changing generation or submit behavior.

Schema-v2 PASCALLI, BUBAS, and BUCHAR support:

```text
bucle gen --language <lang>
bucle submit --language <lang> --what all
```

`bucle submit` copies only records from `generated_files.json`. Optional
`--clean` removes only obsolete selected-artifact files listed by the previous
stable lock; it never recursively deletes directories or unindexed files.
`bucle submit` has no `--backup` option. Use Git for history.

Use `bucle bootstrap --language <lang>` only to create one-time handwritten
starting files for a new language. It is not part of ordinary regeneration.

---

## Validation rules by change type

### If you changed build logic
- reconfigure with the relevant preset
- rebuild the relevant preset
- check that no preset-specific assumption was broken

### If you changed lexer / syntax / parser logic
- inspect the relevant grammar and language tree
- run the narrowest relevant CLI path
- use existing Windows test scripts or existing VS Code launch patterns where possible

### If you changed generator logic
- if the change is in a `.tpl` file: rebuild is sufficient (CMake re-embeds automatically)
- if the change is in an emitter `.cpp`: rebuild `bucle_cppgen`, then regenerate affected outputs
- if the change requires new template keys: update both the `.tpl` file and the emitter call site
- revalidate behavior against the regenerated output
- do not stop after a successful manual edit in `out/generated/`

### If you changed lowering / LLVM pipeline / compile flow
- validate using the relevant compile path
- check the narrowest affected language frontend first
- preserve LLVM/LLD integration assumptions
- direct every `.exe`, `.dll`, `.obj`, `.bc`, `.ll`, BIR, IR, and related
  compile artifact produced during ad-hoc validation to a subfolder of `out/`
  or `local/` — never leave such files in the project root, source trees,
  user-profile directories, or external temp directories

### If you changed CLI behavior
- validate the affected command
- preserve argument naming and existing behavior unless the task explicitly demands a breaking change

---

## Preferred problem-solving order

When fixing a bug:

1. identify whether the failing code is canonical or generated
2. locate the true source of authority
3. **if this is a decision point — stop and present options before proceeding**
4. implement the smallest fix at the authority point
5. regenerate if needed
6. rebuild
7. run the narrowest relevant validation
8. deliver a completion summary (files changed / regenerated / validated / remaining risk)
8. Editor diagnostics are not a work queue. Treat diagnostics as relevant only when they directly concern the requested task or block build, test, generation, or execution.

---

## Forbidden shortcuts
- **using the debug preset** — `clang-cl-debug (buchar/dev)` / `build-clang-cl-debug-(buchar/dev)` are permanently forbidden; all builds use release presets only
- final fixes only in `out/generated/`
- header-level `using`
- `using namespace std;`
- hidden include dependencies
- `dynamic_cast` / RTTI-based design in LLVM-style areas
- new exception-based control flow
- manual edits to `out/build/`
- broad refactors without request
- replacing the current Windows + VS Code + CMake workflow with a different workflow without request
- staging, committing, or pushing Git changes without explicit developer instruction
- collapsing a decision gate into implementation without explicit approval
- writing BUCHAR / PASCALLI / BUBAS executables or compile artifacts outside
  repository subfolders rooted at `out/` or `local/`
- leaving ad-hoc `.ll` / BIR / IR output files in the project root — during
  implementation-phase validation always direct output explicitly to `out/ir/`
  or `local/playground/`; harness goldens under `tests/` are exempt
- opportunistic spelling, grammar, typography, Markdown-lint, or prose-style fixes
  in documentation, comments, generated notes, or Markdown files  

---

## Completion criteria

A task is complete only if:

- the change is made in the correct source-of-truth location
- generated output is regenerated when required
- the relevant preset still configures/builds
- the narrowest relevant execution/test path was exercised
- the final summary states:
  - which files were changed
  - whether generated files were regenerated
  - what was validated
  - any remaining risk or follow-up needed
- no unrelated Markdown/prose cleanup was performed unless explicitly requested
