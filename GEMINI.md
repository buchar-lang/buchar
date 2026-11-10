<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Repository AI Agent Policy

`AGENTS.md` is the canonical copy of this policy. `CLAUDE.md` and `GEMINI.md`
are identical mirrors for Claude Code and Gemini CLI. Run
`python tests/docs/validate_agent_docs.py` after changing any of the three.

This policy states every rule once, in the imperative. Rationale, gate history,
and layer detail belong in the contract each section names, never here.

## Mission and default behavior

Contribute conservatively to the BUCHAR / BUCLE compiler environment: C++17,
CMake, LLVM/LLD, VS Code, and native Windows. Make the smallest correct change,
preserve architecture and existing workflows, and do not invent infrastructure
when the repository already supplies it.

## Fast session bootstrap

At task start and after context compaction, read only:

`docs/references/development/agent_session_bootstrap_router.md`

Select one route and run its discovery commands. Do not preload documentation
bundles, the phase logs, or language `implementation_status.md` pages. Current
language support is established from active harnesses, canonical grammar/JSON,
and handwritten source. For language syntax or an ad-hoc program, start at the
generated guide: `docs/languages/buchar/overview/buchar_ai_guide.md`,
`docs/languages/pascalli/overview/pascalli_ai_guide.md`, or
`docs/languages/bubas/overview/language_ai_guide.md`.

Before changing a layer, read the contract that carries its detail:

| Layer | Rules here | Contract |
| --- | --- | --- |
| Git, branches, promotion | Development and Git safety | `docs/references/development/git_pipeline.md` |
| `todo.md`, phase logs, codes | Work tracking and completion | `docs/references/development/work_tracking_contract.md` |
| `out/`, `local/` | Safety and scope 7 | `docs/references/development/worktree_folders_contract.md` |
| Parity, harness strategies | P1-P6 | `docs/references/architecture/parity_and_validation.md` |
| Generation, lowering tiers, language boundaries | LA1-LA6, SG1 | `docs/references/architecture/language_generation_contract.md` |
| Core, runtime fragments, harness, paths | P5, LA4 | `docs/references/development/engineering_constraints.md` |
| Language AI guides | LA7 | `docs/references/development/language_ai_guide_authoring.md` |
| Decision gates, decision record | Decision-gate protocol | `docs/references/development/decision_record_contract.md` |
| Feature catalogues, status pages | Work tracking and completion | `docs/references/development/feature_catalogue_contract.md` |

If evidence exposes an architectural choice rather than a mechanical change,
use the decision gate below.

## Decision-gate protocol

The developer retains architectural and strategic authority. Stop before edits
that choose architecture, layer boundaries, abstractions, contracts, generator
workflow, or cross-component infrastructure.

At a gate:

1. state the decision and why it matters;
2. present two to four concrete options and trade-offs;
3. recommend one option with reasons;
4. ask for explicit approval before implementation;
5. once resolved, record it in the home its governing path routes to.

A gate is named `DG-<phasecode>-<letter>`. Its home is computed, never chosen:
`python tests/docs/decision_routes.py <governing-path>`.

Do not pause for a mechanical fix already determined by repository policy.

## Educational guidance

For non-trivial work, briefly explain the governing design principle, name a
relevant pattern when useful, say why it fits this repository, and expose
material assumptions. Explain relevant LLVM/compiler/systems concepts in
context without expanding routine details.

## Work tracking and completion

Before multi-step implementation, add a named phase to `docs/todo.md`, with
its kind: `feature-implementation`, `fix`, `refactor`, or
`other-maintenance`. The maintainer assigns its code: it is the `<phasecode>`
of the phase branch; when no branch names one, ask. Confirm it under `Codes in use` in
`out/docs/phase_index.md`, which is generated and untracked - regenerate it
with `python tests/docs/generate_phase_index.py` before reading it. When a phase
is complete and validated, write its log to
`docs/references/development/logs/<part>-<code>.md` with commit hash (or
`pending`), date, and concise summary, then remove it from `docs/todo.md` and
regenerate the index. One file per phase: never append to another phase's log,
and never rename one - the name is the phase identity every link uses.

`docs/todo.md` holds open work only, one capped queue entry per phase; a
specification longer than that goes to
`docs/references/phases/<part>-<code>.md`. A resolved decision gate is recorded
in its routed home, never in `todo.md`; a finding that still constrains open
work stays, rewritten as a constraint rather than as history.
`docs/design_principles.md` holds principles, not execution steps. A phase that
changes what a language offers updates that language's feature catalogue and
names the entries in its log; a language's status page is generated from it.

Detailed contract:
`docs/references/development/work_tracking_contract.md`.

A task is complete only when the change is at the canonical authority, required
generated output is regenerated, the relevant release preset remains valid, the
narrowest meaningful execution/test was run, and no unrelated cleanup was made.
Every completed task reports:

- **Files changed**
- **Generated files regenerated**
- **Validated** — builds and tests executed, with their results, including
  every failure
- **Remaining risk** — unresolved risk and any deviation from the phase
  specification

## Safety and scope

1. Inspect project philosophy before changing architecture, CLI, AST,
   lexer/parser contracts, lowering, generation, or testing policy.
2. `out/generated/` is diagnostic/generated output, never the final authority.
   Fix canonical input or generator, regenerate, rebuild, and validate.
3. Never edit `out/build/` or finish a fix only in generated output.
4. Preserve unrelated dirty-worktree changes. No opportunistic refactors,
   renames, reorganizations, or prose cleanup.
5. Do not change `.codex/`/`.claude/` safety configuration unless explicitly
   requested. Every Git operation, including remote configuration, is governed
   by `Development and Git safety`, which admits no exception.
6. Use only the release presets `llvm-mingw-release-dev` /
   `build-llvm-mingw-release-dev` and `llvm-mingw-release-stable` /
   `build-llvm-mingw-release-stable`. There is no debug preset of any ABI. The
   whole build targets `x86_64-w64-mingw32` against a private sysroot; an
   artifact from another ABI must never enter a build tree.

   Regenerate before the first Dev build of a phase. `out/generated/` is
   untracked and per-worktree, so a clean branch routinely carries products
   generated from an older baseline; a stale tree yields a compiler predating
   the branch, and its test failures are indistinguishable from a real
   regression. Do not diagnose a first Dev build's failures before
   regenerating:

   ```powershell
   $bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
   foreach ($lang in "buchar", "pascalli", "bubas") {
     & $bucle gen --language $lang
   }
   cmake --build --preset build-llvm-mingw-release-dev
   ```

   The generator is core C++ reading canonical grammar and JSON, so a
   `bucle.exe` whose own frontend is stale still emits correct products. If
   neither build tree holds one, build `llvm-mingw-release-stable` first - it
   needs no generated input - then generate, then build Dev.
7. `out/` holds only what a repository tool or a documented recipe writes from
   the tracked tree, for distribution or for reuse; it is safe to delete.
   `local/` is the development arena: `playground/<language>/` for phase
   source, `tmp/<phase-or-tool>/` for scratch artifacts and harness work,
   `logs/<phase>/` for captured logs; it is safe to delete. Never add a
   top-level folder to either. A phase log names no `local/` path. Emit every
   executable, object, IR, BIR, bitcode, DLL, and other compile artifact
   through an explicit output directory.
8. Documentation-only diagnostics are advisory unless cleanup is requested.

These constraints are non-negotiable. Editor diagnostics are not a work queue;
act on them only when they concern the requested task or block its build, test,
generation, or execution.

## Development and Git safety

The maintainer owns every operation that writes Git refs, history, or remotes.
Agents own working-tree content only. Identify the canonical repository, the
integration worktree, and each agent worktree with `git worktree list`; never
assume a filesystem path.

**Scope of work**

1. Read `docs/todo.md`, the relevant implementation record, and this policy
   before changing code.
2. Work only on the assigned development phase. Do not implement later phases
   or unrelated cleanup.
3. Work only inside your own assigned worktree. Never edit, build, or run tests
   in the canonical repository, in the integration worktree, or in another
   agent's worktree.
4. Before editing, verify the worktree is clean and based on the current
   `integration` baseline. If it is dirty, detached, or sitting on `main` or
   `integration`, stop and report. Never clean, reset, or switch it yourself.
5. Work only on the dedicated phase branch, named
   `<agent>/<codebasepart>/<phasecode>`, where `<agent>` is `codex` or
   `claude`, `<codebasepart>` is `BUCLE`, `BUCHAR`, `PASCALLI`, `BUBAS`,
   `DOCS`, `MSVSC`, `CLI`, or `OTHER`, and `<phasecode>` is the short
   alphanumeric code used in `docs/todo.md`, the phase log, the commit subject
   `<part>/<code>: <summary>`, and
   `out/docs/phase_index.md`. The maintainer creates the
   branch before the phase begins.
6. Never work directly on `main` or `integration`.
7. Never reuse a completed phase branch for another phase.

**Git operations**

8. Do not create, amend, squash, rebase, merge, cherry-pick, tag, push, or
   delete Git commits or branches.
9. The human maintainer exclusively creates phase branches, stages files,
   creates commits, integrates branches, fetches, and pushes.
10. Do not discard, overwrite, reset, or clean changes you did not create.
11. Do not run destructive or ref-writing Git commands, including
    `reset --hard`, `clean -fd`, forced checkout, force-push, `stash`,
    `restore`, `checkout -- <path>`, `worktree add/remove/prune`, `remote`
    other than its read-only `-v`, `show`, and `get-url` forms, `config`, `gc`,
    and `reflog expire`.
12. Leave the worktree uncommitted and ready for human review.

**Change discipline**

13. Preserve existing architecture, naming, formatting, ownership rules, and
    documented language contracts.
14. Make the smallest coherent change that fully implements the assigned phase.
15. Do not introduce compatibility layers, fallback behavior, speculative
    abstractions, or unrelated refactoring unless the phase contract requires
    them.
16. Update implementation, tests, documentation, manifests, and generated
    metadata when the phase requires them.
17. Treat parser, AST, semantic analysis, lowering, runtime behavior,
    diagnostics, and tests as one vertical feature contract.

**Verification and reporting**

18. Before reporting completion, run the builds and tests required by
    `Build and validation`, including the complete suite when the change
    affects shared infrastructure or several subsystems, and report with the
    summary in `Work tracking and completion`.
19. Never hide failing tests, weaken assertions, or edit expected results
    merely to make tests pass.

Promotion is maintainer-owned and runs in no agent worktree; agents perform no
step of it and must not anticipate one.

Detailed contract:
`docs/references/development/git_pipeline.md`.

## Dynamic and hardcoded parity

Both compilation modes must have identical meaning and derived outputs. Every
implementation roadmap must cover parity by design and verification. The fused
`bucle` CLI alone exposes both modes and must link every language provider; a
language cut CLI is hardcoded-only and never exposes `--mode dynamic`. Adding a
cut CLI therefore also wires its provider into `bucle` in `CMakeLists.txt`.

### Tool kinds

Three kinds of executable exist. Each links and exposes only its own set:

| Kind | Executables | Modes | Links |
| --- | --- | --- | --- |
| Fused CLI | `bucle` | hardcoded and dynamic | every language provider, the whole pipeline, LLVM |
| Language cut CLI | `buchar`, `pascalli`, `bubas` | hardcoded only | its own provider, the whole pipeline, LLVM |
| Grammar workbench | `bglab` | the interpreting parser only | lexer, grammar, parser and AST engine; no provider, semantics, lowering or LLVM |

`bglab` compiles nothing, so P1-P6 do not reach it. It is language-free: it
builds trees from generic nodes registered from the grammar itself, never from
a provider. A change that would give it a provider, a semantic pass or LLVM
makes it a fourth compiler and is a decision gate.

**P1 — Bridge semantic AST passes.** Every C++ AST pass that populates
`sem::Context` must run in both modes. In `run_dynamic_pipeline`, register it
with `PassManager::addASTByName` before `interpretSemanticPackage`; transfer
owned objects (`scopes`, `symbols`) before containers of their raw pointers.

**P2 — Preserve context across interpreter reset.** `interpretSemanticPackage`
starts with `sem = {}`. When adding a pre-populated `sem::Context` field, update
both save and restore sections in `src/compiler/sem/interpreter.cpp`; restore
owned `unique_ptr<Scope>` objects before raw `Scope*` containers.

**P3 — Update every generic lowering-op site atomically.** A new Tier-A op must
update `src/compiler/dyn-lower/validator.cpp`,
`src/compiler/dyn-lower/interpreter.cpp`, and
`src/gen/emit_lower_package.cpp`, plus the node-to-op mapping in
`languages/<lang>/lowering/<lang>_lower.json`; then regenerate and submit. An
op missing from the emitter can silently become a generated no-op.

**P4 — Compile unit dependencies through the hardcoded provider.** Unit file
I/O, cycle detection, and scope injection require `ModuleResolutionPass`. In
EXE compilation, obtain paths from `sem.unitFilePaths`, create the provider via
`ProviderRegistry::instance().make(langKey)`, parse with
`parse_file_with_spec`, and call `run_pipeline_on_ast(mode = Hardcoded)`. The
outer mode governs the program, not dependency compilation.

**P5 — One runtime module per program.** A program build — `--emit exe`,
`bucle run`, in-memory — owns exactly one runtime module, the only definition of
every runtime symbol and of all runtime state, reaching the program as
`program_runtime.obj` or as one more JIT module. Main and every unit only
declare the runtime they call. Above `-O 0` each program module also carries an
inlinable copy whose external functions are `available_externally` and whose
runtime state is declared, never defined. A unit never materializes a runtime,
even emitted standalone; a standalone non-unit emission does. Both modes route
through `run_pipeline_on_ast` and `finalize_program_runtime`. Keep the
`F.blocks.empty()` guard in `bir_to_llvm.cpp` step 1: a unit's runtime symbols
are declaration-only stubs, and internalizing one unbinds the unit from the
program's runtime module.

**P6 — Require parity coverage immediately.** New supported cases must pass
dynamic and hardcoded comparison before goldens are accepted. No permanent
skip is allowed for a correctly implemented op. Every language's compile
harness compares diagnostics, runtime exit and stdout between the modes;
`--deep` adds the semantic, BIR and LLVM IR dumps for every language. A deep
golden is checked only where a case carries one, and how many cases carry one
differs by language, so never infer from one language's goldens what another
pins.

Detailed contract:
`docs/references/architecture/parity_and_validation.md`.

## Language authoring boundaries

**LA1 — Keep language policy out of core.** Never add a language-named or
language-assuming function, type, field, runtime name, representation, or
behavior to `include/bucle/`, `src/compiler/`, or `src/gen/`. It belongs in
`languages/<lang>/` unless the abstraction is genuinely language-independent.

**LA2 — Classify every lowering op first.** Tier A is fully generic logic and
runtime vocabulary in `bucle_lower_ops`. Tier B is shared logic whose runtime
names are parameters supplied by `lower.json`. Tier C is language-specific
logic under `languages/<lang>/lowering/`. Prefer Tier B whenever only names
vary; never put Tier C in core.

**LA3 — Subclass language lowering state.** Language-specific slots,
discriminators, program counters, or similar state belong in a language
`LoweringContext` subclass under `languages/<lang>/lowering/include/`. Both
dynamic and generated hardcoded lowerers construct it; supplemental dispatch
downcasts to it. Never promote such state to generic `LoweringContext`.

**LA4 — Keep language runtime materialization in the language.** Put it in
`languages/<lang>/lowering/src/<lang>_runtime.cpp` and register it with
`registerLanguageRuntime("<lang>", callback)`. Never add language-specific
`define<Lang>*BodyIfNeeded` calls to core `llvm_runtime.cpp`. Core retains CRT
wrappers, generic read/write helpers, and ARC infrastructure only.

A runtime authored as C is a **fragment** on the same boundary: its source and
`*_abi.json` live in the language tree, `bucle_add_runtime_fragment` declares
it, and `registerRuntimeFragment` registers it beside the materializer. A
fragment restates nothing core owns - no CRT or platform declaration, ARC or
string layout, or allocation convention - and includes only its generated
`<owner>_rt_abi.h`, the BUCLE-owned headers under
`src/compiler/backend/runtime/fragments/`, at most one language-private header
named through `PRIVATE_HEADERS`, and a public provider ABI header named through
`PROVIDER_HEADERS`. An allocation result is never stored unchecked.
`bucle_libm_rt` is the one C++ fragment; a second, or one that needs the C++
standard library, is a decision gate. Read *Runtime fragments and the runtime
ABI* in `docs/references/development/engineering_constraints.md` before writing
or changing a fragment; `tests/runtime/check_runtime_fragments.py` enforces it.

**LA5 — Apply the Tier-C three-site rule.** A Tier-C op must update the
language's `registerLanguageOpcodes` registration, its
`registerLangOpcodeDispatcher` dispatcher, the language supplement in
`src/gen/emit_lower_package.cpp`, and the language lowering JSON, followed by
regeneration/submission. Tier B adds no C++ op site: pass its runtime names from
the language JSON and regenerate.

**LA6 — Preserve language-op parity.** Tier-C dynamic dispatch must produce the
same BIR and executable behavior as the generated hardcoded engine. Correctly
implemented ops receive no permanent harness skip.

**LA7 — Keep language AI guides offline and snippet-first.** A language AI
guide serves a reader with no access to this repository: it carries no phase
code, decision-gate code, roadmap, design rationale, or compiler internal, and
mentions no construct the grammar does not accept. Every guide is generated:
edit its authoring master
(`docs/languages/<lang>/authoring/*_ai_guide_master.md`) and the cases it
references, never the generated guide, and regenerate with
`python tests/docs/render_snippet_docs.py`. Contract:
`docs/references/development/language_ai_guide_authoring.md`.

**SG1 — Semantics owns semantic errors.** Type, kind, dimension, and other
semantic mismatches require source-located diagnostics before LLVM emission.
Lowering and LLVM verification are not diagnostic fallbacks. Raw LLVM in a
type-error golden or `IR verification failed` indicates a semantic-pass defect.

Detailed contract:
`docs/references/architecture/language_generation_contract.md`.

## Canonical ownership

Canonical language input is the grammar and the AST, semantic, and lowering
JSON under `languages/<lang>/`. Every frontend, pass, and lowering product
below it is derived, never authored.

Frontend, AST, semantic, and lowering sources have independent
`BUCLE_LANG_<LANG>_*_SOURCE` Dev/Stable selectors. Inspect `CMakeLists.txt`
instead of assuming a single mode switch.

Supported selectors are `Dev`, `Stable`, and where defined `Off`. Dev selects
the corresponding `out/generated/languages/<lang>/...` product; Stable selects
the submitted `languages/<lang>/...` product. Do not move files between those
trees casually or finish a fix in generated output.

Fixed generator scaffold text belongs in `src/gen/templates/**/*.tpl`, literal
output with `{{KEY}}` placeholders; computed or conditional emission, loops,
and new output sections belong in `src/gen/emit_*.cpp`. A new variable requires
both the template key and the emitter value. Use `tpl_render` and shared helpers
from `gen_common.hpp`; do not reimplement them or escape template text as if it
were a C++ string literal. The next CMake build re-embeds templates.

`bucle submit` is index-controlled: it copies only `generated_files.json`
records. `--clean` may remove only obsolete selected artifacts recorded by the
previous stable lock, never directories or unindexed files. There is no
`--backup`; use Git. `bucle bootstrap` is for one-time handwritten starting
files, not ordinary regeneration.

## C++ and LLVM rules

- C++17; no exceptions or RTTI for LLVM-style hierarchies.
- No `using` declarations/directives in headers; always qualify `std::`.
- In implementation files, avoid `using namespace`; never use
  `using namespace std;`.
- Headers are self-contained, include what they use, use classic include
  guards, and keep implementations in `.cpp` unless required inline.
- Do not introduce `#pragma once`. Keep private helpers out of public headers
  and avoid non-trivial global static construction/destruction.
- Implementation files include their primary header first, followed by
  local/private, project, LLVM/LLD, then system/standard headers.
- Preserve lexer, syntax, parser, AST, passes, BIR, lowering, backend, CLI, and
  language target boundaries from CMake; avoid circular or hidden coupling.
- Prefer LLVM casting idioms and `llvm::raw_ostream`; avoid `std::endl` unless
  flushing is required.
- Treat warnings as defects. Isolate unavoidable platform-specific behavior. Do
  not add redundant `inline` to members defined inside a class.
- Use the repository file banner and close namespace blocks with comments.
  Select the BUCLE, BUCHAR, or PASCALLI subheader matching file ownership.
- AST remains source-shaped; semantics produces checked context; BIR is the
  shared execution IR; LLVM is backend realization, not language policy.

`ASTComputer` and `ASTAssembler` remain the primary frontend-authoring
foundation. PASCALLI is a reusable-infrastructure proving ground for BUCHAR,
not a throwaway frontend. Extract genuinely shared facilities into BUCLE, but
keep syntax and language semantic policy in language trees.

## Build and validation

Use preset commands only:

```powershell
cmake --preset llvm-mingw-release-dev
cmake --build --preset build-llvm-mingw-release-dev
```

Every harness command names the tree it tests with `--build <dev|stable>`.
Building a preset does not select it: both trees install side by side, and the
harness refuses to guess between them. Standalone checkers that take no flag
read `BUCLE_BUILD`; `BUCLE=<path>` names an executable directly and outranks
both. Before inventing a workflow, inspect `.vscode/launch.json`,
`src/scripts/windows/`, and the harness scripts.

```powershell
python tests/harness/test.py run <language> <frontend|compile> `
  --strategy <hardcoded|dynamic|parity|campaign> --jobs auto --build dev
python tests/harness/test.py update <language> <frontend|compile> `
  --case <case> --write-missing --build dev
python tests/harness/test.py diagnose --build <dev|stable>
python tests/harness/test.py idempotence --language <language> --build <dev|stable>
```

Start with the narrowest relevant case, use `campaign` during partial
implementation, and run complete `parity` before completing a campaign or when
shared infrastructure is touched. New or changed cases must pass parity before
their goldens are accepted; golden updates enforce this. Add `--deep` when
semantic tables, BIR, and LLVM IR are relevant. The router's *Validation
routes* define each strategy.

Validation obligations by change type:

- Build wiring: reconfigure and rebuild the relevant release preset; check
  preset-specific assumptions.
- Lexer/parser/grammar: inspect canonical grammar, regenerate when required,
  and run the narrowest parser/CLI harness.
- Generator: rebuild the generator, regenerate affected products, and validate
  them; a `.tpl` change is re-embedded by the build.
- Lowering/backend/compile: run the affected compile path and language harness;
  keep every emitted artifact under `out/` or `local/`.
- CLI: exercise the changed command. Never rename or break `lex`, `gen`,
  `parse`, `submit`, `compile`, or other established names and behavior unless
  a breaking change was requested.

For generation/submit changes, read the generation contract, modify canonical
inputs or emitters, regenerate with `bucle gen --language <lang>`, and submit
only indexed records with `bucle submit --language <lang> --what all`.
