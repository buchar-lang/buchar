<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Repository AI Agent Policy

`AGENTS.md` is the canonical copy of this policy. `CLAUDE.md` and `GEMINI.md`
are identical mirrors for Claude Code and Gemini CLI. Run
`python tests/docs/validate_agent_docs.py` after changing any of the three.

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
4. ask for explicit approval before implementation.

Do not pause for a mechanical fix already determined by repository policy.

## Educational guidance

For non-trivial work, briefly explain the governing design principle, name a
relevant pattern when useful, say why it fits this repository, and expose
material assumptions. Explain relevant LLVM/compiler/systems concepts in
context without expanding routine details.

## Work tracking and completion

Before multi-step implementation, add a named phase to `docs/todo.md`. Choose
its code from `Codes in use` in `out/docs/phase_index.md`, which is generated
and untracked - regenerate it with
`python tests/docs/generate_phase_index.py` before reading it. When a phase is
complete and validated, write its log to
`docs/references/development/logs/<part>-<code>.md` with commit hash (or
`pending`), date, and concise summary, then remove it from `docs/todo.md` and
regenerate the index. One file per phase: never append to another phase's log,
and never rename one - the name is the phase identity every link uses.

`docs/todo.md` holds open work only, one capped queue entry per phase; a
specification longer than that goes to
`docs/references/phases/<part>-<code>.md`. A resolved decision gate moves to the
owning design document, never to `todo.md`; a finding that still constrains open
work stays, rewritten as a constraint rather than as history. `docs/visions.md`
holds rationale, not execution steps.

Detailed contract:
`docs/references/development/work_tracking_contract.md`.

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
6. Use only release presets:
   - `llvm-mingw-release-dev` / `build-llvm-mingw-release-dev`
   - `llvm-mingw-release-stable` / `build-llvm-mingw-release-stable`
   These are the only presets `CMakePresets.json` defines. The move to
   LLVM-MinGW removed the MSVC-ABI clang-cl presets and left no debug preset of
   any ABI, so there is no debug configuration to select. The whole build
   targets `x86_64-w64-mingw32` against a private sysroot; an artifact from
   another ABI must never enter a build tree.

   Regenerate before the first Dev build of a phase. `out/generated/` is
   untracked and per-worktree, so a clean branch routinely carries products
   generated from an older baseline. Dev compiles the language frontends from
   those products, so a stale tree yields a compiler predating the branch, and
   its test failures are indistinguishable from a real regression. Do not
   diagnose a first Dev build's failures before regenerating:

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
   compiles from the submitted `languages/<lang>/` tree and needs no generated
   input - then generate, then build Dev.
7. `out/` holds only what a repository tool or a documented recipe writes from
   the tracked tree, for distribution or for reuse; it is safe to delete.
   `local/` is the development arena: `playground/<language>/` for phase
   source, `tmp/<phase-or-tool>/` for scratch artifacts and harness work,
   `logs/<phase>/` for captured logs; it is safe to delete. Never add a
   top-level folder to either. A phase log names no `local/` path. Emit every
   executable, object, IR, BIR, bitcode, DLL, and other compile artifact
   through an explicit output directory. Folder contract:
   `docs/references/development/worktree_folders_contract.md`.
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
    affects shared infrastructure or several subsystems.
19. Never hide failing tests, weaken assertions, or edit expected results
    merely to make tests pass.
20. Report completion with the structured summary in
    `Work tracking and completion`.

Promotion is maintainer-owned and runs in no agent worktree. A phase branch
starts at `integration`, merges back into `integration` with `--no-ff`, is
validated in the integration worktree, and reaches `main` only by fast-forward.
Agents perform no step of this and must not anticipate one.

Detailed contract:
`docs/references/development/git_pipeline.md`.

## Dynamic and hardcoded parity

Both compilation modes must have identical meaning and derived outputs. Every
implementation roadmap must cover parity by design and verification. The fused
`bucle` CLI alone exposes both modes; language cut CLIs are hardcoded-only.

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
every runtime symbol and of all runtime state. Main and every unit declare the
runtime they call; the collected union is materialized once into the program's
runtime module and reaches the program as `program_runtime.obj` on the link
line, or as one more module in the JIT domain. Above `-O 0` each program module
also carries an inlinable copy of the bodies it calls (`BUCLE/RUNTIME-14`): the
copy's external functions are `available_externally`, its runtime state is
declared and never defined, and only local code is duplicated. `--lto` changes
how those modules are optimized, never what they own. A unit never materializes
a runtime, even emitted standalone. A standalone non-unit emission still does,
so it stays independently linkable and remains the artifact the runtime ABI
audit harvests. Both modes route through `run_pipeline_on_ast` and
`finalize_program_runtime`, so neither can acquire a private runtime.

This replaces the unit `InternalLinkage` demotion, which existed only because
units carried duplicate runtime definitions. Its `F.blocks.empty()` guard in
`bir_to_llvm.cpp` step 1 stays and matters more than before: every runtime
symbol a unit lowers is a declaration-only stub until the inlinable copy
arrives, and internalizing one would stop the unit binding to the program's
runtime module.

**P6 — Require parity coverage immediately.** New supported cases must pass
dynamic and hardcoded comparison before goldens are accepted. No permanent
skip is allowed for a correctly implemented op. Harness observations are
language-specific: PASCALLI checks sem/BIR/LLVM/stdout; do not attribute that
artifact set to BUBAS or BUCHAR.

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

A runtime authored as C is a **fragment** and follows the same boundary. Its
source and its `*_abi.json` description live in the language tree, the build
declares it with `bucle_add_runtime_fragment`, and the language registers it
with `registerRuntimeFragment` beside its materializer. A fragment includes its
own generated `<owner>_rt_abi.h`, the BUCLE-owned headers under
`src/compiler/backend/runtime/fragments/`, and at most one header private to its
own language. The BUCLE-owned set is: `bucle_rt_platform.h` for the C runtime
and, since `BUCLE/DYNLOAD-1`, for the target platform's own entry points too,
always; `bucle_rt_alloc.h` for the checked allocation doors, whenever it
allocates at a site with no status channel to fail into; `bucle_rt_arc.h` for the
ARC object model when it allocates one; `bucle_rt_status.h` for the structured
kernel result; `bucle_rt_workspace.h` for the scratch-and-result ownership
convention; and `bucle_rt_string.h` for the shared heap-string payload when it
reads or writes one. It restates neither a CRT declaration, nor a platform
declaration, nor an ARC layout, nor a string layout, nor an allocation
convention of its own.

A runtime authored in C++ is a fragment on the same terms, and there is one:
`bucle_libm_rt`, the program's own elementary functions, which wraps LLVM libc
vendored under `third_party/llvm-libc` (DG-7-23-B). Its entry points are
`extern "C"` and described in `bucle_abi.json`. It compiles with
`-fno-exceptions -fno-rtti -nostdinc++` on top of every C fragment flag, reaches
no C runtime, no platform and no C++ runtime, and includes only its generated
ABI header and the vendored tree, so it includes no platform door. The vendored
sources compile as `UNITS`, each under a namespace of its own, linked into its
one bitcode. The compiler folds with the same code at the same target
(`bucle::runtime::libm`), so a fold site never calls `std::` for a
transcendental function. `tests/runtime/check_runtime_fragments.py` enforces
this as its check 12. A second C++ fragment, or one that needs the C++ standard
library, is a decision gate.

A **language-private fragment header** lives at
`languages/<lang>/runtime/<lang>_rt_shared.h` and is included only by fragments
of that language (DG-LA4-A). It carries what two of one language's own fragments
must agree on and core has no opinion about - a resource payload struct, a
backend vtable - and it obeys four rules
`tests/runtime/check_runtime_fragments.py` enforces rather than trusts: it
includes only BUCLE-owned fragment headers and freestanding C headers; it
declares no CRT symbol and no `bucle_*` symbol; it defines no type name a
BUCLE-owned header already defines; and it is never included by another
language's fragment. The build enforces the last by construction too - the
directory reaches a fragment through `bucle_add_runtime_fragment`'s
`PRIVATE_HEADERS`, named per fragment rather than added for every language. This
category exists because LA4's purpose is negative - restate nothing core owns -
while its form is an allowlist, and an allowlist over-blocks whatever its author
did not foresee. Widening it by one audited category is the fix; routing around
it is not.

A **public provider ABI header** lives at `languages/<lang>/providers/*.h` and is
the frozen contract a third-party implementation compiles against outside this
repository (BUCHAR/7-2D). The fragment that negotiates with such an
implementation reaches it through `bucle_add_runtime_fragment`'s
`PROVIDER_HEADERS`, again named per fragment. Its four limits are LA4's purpose
restated for a reader who has nothing else from this tree, and
`tests/runtime/check_runtime_fragments.py` enforces each: it includes only
freestanding C headers - not a BUCLE-owned fragment header, not a generated
`<owner>_rt_abi.h`, not the language's private one; it declares no symbol at
all, carrying types, macros and function-pointer typedefs alone, because a
provider ABI is a table a loaded module fills in and there is nothing in it to
link against; it defines no type name a BUCLE-owned header already defines; and
it is never included by another language's fragment.

The category is DG-LA4-A's own precedent, applied to the case that gate did not
have. The alternative was a host-side copy of the layout a third party
compiles against - one layout stated twice, with nothing to keep the two equal
and a miscomputation rather than a link error when they drift, which is exactly
what the private category's third limit exists to prevent, one level further out
where no audit could see it.

An allocation result is never stored unchecked: a kernel with a workspace tests
`bucle_rt_ws_failed` and aborts, and everything else takes a checked door, which
traps with a diagnostic naming the operation. Selecting, linking, and internalizing fragments is core and carries no
language name, as is neutralizing the compile-time stamp clang leaves on a
fragment body so it inlines into generated code exactly as an IRBuilder body
does. A fragment and an IRBuilder definer are interchangeable to the module that
needs a symbol, so a domain converts one symbol at a time.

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
guide serves a reader with no access to this repository. Never
add a phase code, decision-gate code, roadmap sentence, design rationale, or
compiler internal to one, and never mention a construct the grammar does not
accept. Describe behavior in the present tense, carry it in a snippet, and put
expected output in a trailing comment. Rationale belongs in
`design_visions_and_plans.md`, status in `implementation_status.md`.

Every language guide is generated from an authoring master and active harness
cases. The masters are `authoring/buchar_ai_guide_master.md`,
`authoring/pascalli_ai_guide_master.md`, and
`authoring/bubas_ai_guide_master.md` in their respective language directories.
Edit the applicable master and its referenced cases, never the generated
guide. Positive,
compile-error, and runtime-error snippets live in separate cases. Regenerate
with `python tests/docs/render_snippet_docs.py`; the documentation validator
rejects stale output or a directive whose declared outcome disagrees with its
case markers. A named compile-error region must own a source-located diagnostic
in that case's golden; an earlier failure elsewhere in the case is not evidence.

**SG1 — Semantics owns semantic errors.** Type, kind, dimension, and other
semantic mismatches require source-located diagnostics before LLVM emission.
Lowering and LLVM verification are not diagnostic fallbacks. Raw LLVM in a
type-error golden or `IR verification failed` indicates a semantic-pass defect.

Detailed contract:
`docs/references/architecture/language_generation_contract.md`.
Guide authoring contract:
`docs/references/development/language_ai_guide_authoring.md`.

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

Fixed generator scaffold text belongs in `.tpl`; computed/conditional emission
belongs in `src/gen/emit_*.cpp`. Templates are embedded automatically by the
next CMake build.

`src/gen/templates/**/*.tpl` contains literal output text with `{{KEY}}`
placeholders. A new variable requires both the template key and emitter value;
loops, conditions, and new output sections belong in the emitter. Use
`tpl_render` and shared helpers from `gen_common.hpp`; do not reimplement them
or escape template text as if it were a C++ string literal.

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
- Prefer guard clauses and range loops where clearer. Treat warnings as defects.
- Prefer portable code and isolate unavoidable platform-specific behavior. Do
  not add redundant `inline` to members defined inside a class.
- Use the repository file banner and close namespace blocks with comments.
  Select the BUCLE, BUCHAR, or PASCALLI subheader matching file ownership.
- AST remains source-shaped; semantics produces checked context; BIR is the
  shared execution IR; LLVM is backend realization, not language policy.

`ASTComputer` and `ASTAssembler` remain the primary frontend-authoring
foundation. PASCALLI is a reusable-infrastructure proving ground for BUCHAR,
not a throwaway frontend. Extract genuinely shared facilities into BUCLE, but
keep syntax and language semantic policy in language trees.

Do not rename or break `lex`, `gen`, `parse`, `submit`, or `compile` casually.
Language cut CLIs are hardcoded-only and must never expose `--mode dynamic`.
The fused `bucle` CLI alone owns both modes and must link each language provider.
Adding a cut CLI therefore also requires wiring its provider into `bucle` in
`CMakeLists.txt`.
Before inventing workflows, inspect `.vscode/launch.json`,
`src/scripts/windows/`, language Windows test scripts, and harness scripts.

## Build and validation

Use preset commands only:

```powershell
cmake --preset llvm-mingw-release-dev
cmake --build --preset build-llvm-mingw-release-dev
```

Every harness command names the tree it tests with `--build <dev|stable>`.
Building a preset does not select it: both trees install side by side, and the
harness refuses to guess between them rather than silently answer for a binary
nobody just built. Standalone checkers that take no flag read `BUCLE_BUILD`;
`BUCLE=<path>` names an executable directly and outranks both.

Start with the narrowest relevant test, then broaden when shared infrastructure
is touched. Primary language harness control panel:

```powershell
python tests/harness/test.py run <language> <frontend|compile> `
  --strategy <hardcoded|dynamic|parity|campaign> --jobs auto --build dev
```

Use the strategies as follows:

- `hardcoded`: complete backward-consistency suite during a campaign.
- `campaign`: complete hardcoded suite plus repeatable focused
  `--parity-case <case>` selections.
- `parity`: complete hardcoded/dynamic gate before completing a campaign.
- `dynamic`: focused dynamic-pipeline diagnosis only.

New or changed cases must pass parity before their goldens are accepted.
Golden updates enforce this automatically:

```powershell
python tests/harness/test.py update <language> <frontend|compile> `
  --case <case> --write-missing --build dev
```

Add `--deep` when semantic tables, BIR, and LLVM IR are relevant. Run aggregate
timing diagnostics and scoped regeneration idempotence with:

```powershell
python tests/harness/test.py diagnose --build <dev|stable>
python tests/harness/test.py idempotence --language <language> --build <dev|stable>
```

Start with the narrowest relevant case, use campaign mode during partial
implementation, and run complete parity when shared infrastructure is touched
or the campaign is completed.

Validation obligations by change type:

- Build wiring: reconfigure and rebuild the relevant release preset; check
  preset-specific assumptions.
- Lexer/parser/grammar: inspect canonical grammar, regenerate when required,
  and run the narrowest parser/CLI harness.
- Generator: rebuild the generator, regenerate affected products, and validate
  them; a `.tpl` change is re-embedded by the build.
- Lowering/backend/compile: run the affected compile path and language harness;
  keep every emitted artifact under `out/` or `local/`.
- CLI: exercise the changed command and preserve established names/behavior
  unless a breaking change was requested.

For generation/submit changes, read the generation contract, modify canonical
inputs or emitters, regenerate with `bucle gen --language <lang>`, and submit
only indexed records with `bucle submit --language <lang> --what all`.

## Completion criteria

A task is complete only when the change is at the canonical authority, required
generated output is regenerated, the relevant release preset remains valid,
the narrowest meaningful execution/test was run, unrelated cleanup was avoided,
and the structured completion summary reports any unverified risk.
