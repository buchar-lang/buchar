<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic and Lowering Wiring

This reference maps the shared BUCLE semantic and AST-to-BIR lowering
infrastructure to the language-owned PASCALLI, BUBAS, and BUCHAR wiring. It covers both
dynamic and hardcoded compilation, generated files, handwritten files,
registrars, JSON sources of truth, and CMake integration.

For the exact regeneration contract and accepted JSON fields, read
[Language Generation and Submit Contract](language_generation_contract.md) and
[JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md).

## Pipeline

Both compile modes enter the shared orchestration in
`src/cli/cmd/compile_engine.cpp`:

```text
source
-> AST
-> runSemanticPipeline
-> sem::Context
-> runLoweringPipeline
-> bir::Module
-> BIR passes
-> lowerBIRtoLLVM
-> materializeBuiltinRuntime
-> LLVM emit / object link
```

The two modes differ before and inside semantic and AST-to-BIR lowering. They
join again at BIR.

| Stage | Dynamic mode | Hardcoded mode |
|---|---|---|
| parser | grammar-driven `CodeParser` | compiled provider parser |
| semantics | JSON `SemanticPackage` interpreter | registered C++ AST passes |
| AST-to-BIR | `LoweringPackage` interpreter | generated `GeneratedLowerer` |
| BIR-to-LLVM | shared | shared |
| runtime materialization | shared registry callbacks | shared registry callbacks |

The fused `bucle` CLI is the parity entry point. Language cut CLIs are
hardcoded-only tools.

## Shared Semantic Wiring

Core semantic files:

| File | Role |
|---|---|
| `include/bucle/compiler/sem/context.hpp` | Shared AST-adjacent semantic facts. |
| `src/compiler/sem/execution.cpp` | Selects dynamic or hardcoded semantics. |
| `src/compiler/sem/package.cpp` | Loads semantic JSON into `SemanticPackage`. |
| `src/compiler/sem/validator.cpp` | Validates declarative semantic packages. |
| `src/compiler/sem/interpreter.cpp` | Executes dynamic semantic passes and dispatches shared ops. |
| `src/compiler/sem/ops/sem_ops.cpp` | Shared `impl_sem_*` operation implementations. |
| `src/compiler/sem/hook_registry.cpp` | Language semantic hook registries. |
| `src/compiler/sem/passes/registry.cpp` | AST/BIR pass factory registries. |
| `src/compiler/sem/passes/pass_plan.cpp` | Per-language aliases and default pass plans. |
| `src/compiler/sem/passes/pass_manager.cpp` | Runs registered hardcoded passes. |
| `src/gen/emit_sem_passes.cpp` | Emits hardcoded semantic package/pass C++. |

Dynamic semantic path:

```text
manifest sem.main
-> loadSemanticPackageFromFile
-> validateSemanticPackage
-> resolveSemanticExecutionOrder
-> optional C++ bridge pre-pass: resolve-uses
-> interpretSemanticPackage
-> shared impl_sem_* functions
-> sem::Context
```

Hardcoded semantic path:

```text
language init
-> pass aliases + default plan
-> PassManager::configureForLanguage
-> generated or handwritten AST pass factories
-> shared impl_sem_* functions where applicable
-> sem::Context
```

`interpretSemanticPackage` resets `sem::Context`. Any facts created by a bridge
pre-pass must be saved and restored there. Owned objects such as scopes and
symbols must be restored before raw-pointer containers such as `unitScopes`.

## Shared Lowering Wiring

Core AST-to-BIR files:

| File | Role |
|---|---|
| `include/bucle/compiler/lowering/context.hpp` | Generic `LoweringContext`; language-neutral BIR-building state only. |
| `src/compiler/lowering/ast_to_bir.cpp` | Registry and front door for hardcoded AST-to-BIR lowerers. |
| `src/compiler/dyn-lower/package.cpp` | Loads lowering JSON into `LoweringPackage`. |
| `src/compiler/dyn-lower/validator.cpp` | Validates core opcodes and language-registered opcodes. |
| `src/compiler/dyn-lower/execution.cpp` | Selects dynamic or hardcoded AST-to-BIR lowering. |
| `src/compiler/dyn-lower/interpreter.cpp` | Executes dynamic lowering packages. |
| `src/compiler/lowering/ops/lower_ops.cpp` | Shared Tier A and Tier B `impl_*` op implementations. |
| `src/gen/emit_lower_package.cpp` | Emits prebuilt package C++ and hardcoded `GeneratedLowerer`. |

Dynamic lowering path:

```text
language init
-> generated lowering_registry.generated.cpp composition adapter
-> registerDynamicLowerer(language, fn)
-> optional registerLangOpcodeDispatcher(language, fn)
-> optional registerLanguageOpcodes(language, exprOps, stmtOps)
-> registerLanguageRuntime(language, fn)

manifest lower.main or registered prebuilt package
-> runLoweringPipeline(mode = Dynamic)
-> language dynamic lowerer
-> LoweringInterpreter
-> shared Tier A/Tier B impl_* ops
-> optional language Tier C dispatcher
-> bir::Module
```

Hardcoded lowering path:

```text
language init
-> registerAstToBirLowerer(language, lowering_entrypoint)
-> runLoweringPipeline(mode = Hardcoded)
-> lowerASTtoBIR
-> language lowering_entrypoint
-> generated_lower_entry
-> generated GeneratedLowerer
-> shared Tier A/Tier B impl_* ops or language Tier C impl_* ops
-> bir::Module
```

Lowering op ownership:

| Tier | Meaning | Location |
|---|---|---|
| A | Fully language-neutral op. | `src/compiler/lowering/ops/lower_ops.cpp` |
| B | Shared logic with language runtime names supplied by JSON args. | `src/compiler/lowering/ops/lower_ops.cpp` plus `<lang>_lower.json` args |
| C | Language-specific logic and usually language-specific context state. | `languages/<lang>/lowering/` |

Tier C ops must not be added to shared core.

## Shared Runtime Wiring

`src/compiler/backend/runtime/llvm_runtime.cpp` materializes generic helpers,
then calls all callbacks registered through:

```text
registerLanguageRuntime(language, callback)
```

Language callbacks live in language trees. They fill bodies only when the
module contains matching declarations. The shared ARC materializer runs after
language callbacks so language string runtimes can declare ARC dependencies.

## Registrar Map

These registration points are required for an end-user executable:

| Registrar | Typical owner | Purpose |
|---|---|---|
| `BUCLE_REGISTER_PROVIDER("<lang>", Provider)` | `languages/<lang>/interface/src/provider_adapter.cpp` | Makes the compiled parser, lexer, and AST registration provider discoverable. |
| `BUCLE_REGISTER_LANGUAGE_INIT("<lang>", fn)` | `languages/<lang>/interface/src/<lang>_control_panel.cpp` | Registers pass plans and the hardcoded AST-to-BIR entrypoint. |
| `registerAstPassFactory(name, factory)` | generated semantic `passes.cpp` or handwritten pass source | Makes hardcoded semantic passes constructible. |
| `registerSemStateHook(lang, name, fn)` | handwritten semantic `json_hooks.cpp`, called by generated `semantic_registry.generated.cpp` | Exposes language semantic hooks to dynamic and generated semantic paths. |
| `registerAstToBirLowerer(lang, fn)` | language control panel | Selects the hardcoded AST-to-BIR entrypoint. |
| `registerDynamicLowerer(lang, fn)` | generated `lowering_registry.generated.cpp` | Selects the handwritten dynamic AST-to-BIR adapter. |
| `registerPrebuiltLoweringPackage(lang, getter)` | generated lowering `package.cpp` | Lets dynamic mode use compiled package data before falling back to JSON. |
| `registerLanguageOpcodes(lang, expr, stmt)` | generated `lowering_registry.generated.cpp` | Registers Tier C allowlists for runtime wiring. Package validation also reads `tierCOpcodes` directly from lowering JSON so generation is independent of initialization side effects. |
| `registerLangOpcodeDispatcher(lang, fn)` | generated `lowering_registry.generated.cpp` | Executes Tier C ops after generic interpreter dispatch. |
| `registerLanguageRuntime(lang, fn)` | handwritten runtime registrar called by generated `lowering_registry.generated.cpp` | Fills language runtime helper bodies after BIR-to-LLVM lowering. |

Provider discovery, language initialization, and generated package registration
retain their existing static registration mechanisms. Semantic hooks, dynamic
lowerers, Tier C dispatchers, Tier C allowlists, and language runtimes are wired
explicitly by generated composition adapters invoked from language initialization.

## CMake Wiring

Root `CMakeLists.txt` performs four relevant steps:

1. Build shared libraries: `bucle_sem`, `bucle_passes`, `bucle_lower_ops`,
   `bucle_lower`, `bucle_lowering`, `bucle_runtime`, and `bucle_llvmutil`.
2. Call `bucle_add_language_frontend(<lang>)` to choose generated or stable
   parser, lexer, AST, and semantic roots.
3. Include `languages/<lang>/cmake/<lang>_init.cmake`.
4. Add the language provider-adapter OBJECT files to both `bucle` and the cut
   CLI so language initialization invokes the explicit composition adapters.

The generated language CMake fragment creates:

```text
bucle_lang_<lang>_provider_adapter
```

It includes stable handwritten language sources and chooses generated or stable
semantic and lowering package/engine files from independent exported roots:

```text
BUCLE_LANG_<LANG>_SEM_ROOT
BUCLE_LANG_<LANG>_LOWER_ROOT
```

## Generated File Map

`bucle gen` writes development outputs under
`out/generated/languages/<lang>/`. These files are not final source of truth.
Promote only the intended artifact with `bucle submit`.

### `bucle gen lexer`

```text
lexer/src/<lang>_lexspec.cpp
lexer/include/bucle/langs/<lang>/lexer/<lang>_tokens.hpp
```

An optional lexer INI is emitted only when configured in the manifest.

### `bucle gen parser`

```text
parser/include/bucle/langs/<lang>/parser/<lang>_parser.hpp
parser/src/<lang>_parser.cpp
parser/src/<lang>_parser_common.hpp
parser/src/rules/<grammar-source>.cpp
```

There is one rules translation unit per emitted grammar source when the parser
uses per-source splitting.

### `bucle gen ast`

```text
ast/include/bucle/langs/<lang>/ast/accept_hook.hpp
ast/include/bucle/langs/<lang>/ast/registry.hpp
ast/include/bucle/langs/<lang>/ast/<batch>.hpp
ast/include/bucle/langs/<lang>/lowering/visitor_api.hpp
ast/src/registry.cpp
ast/src/<batch>.cpp
```

AST batches and their `registerFunction` names come from `<lang>_ast.json`.

### `bucle gen sem`

```text
sem/include/bucle/langs/<lang>/sem/package.hpp
sem/include/bucle/langs/<lang>/sem/passes.hpp
sem/src/package.cpp
sem/src/passes.cpp
```

`package.cpp` materializes the JSON package. `passes.cpp` emits hardcoded AST
passes that call the same shared semantic operations where possible.

### `bucle gen lower`

```text
lowering/include/bucle/langs/<lang>/lowering/package.hpp
lowering/include/bucle/langs/<lang>/lowering/lowering_engine.hpp
lowering/src/package.cpp
lowering/src/lowering_engine.cpp
```

`package.cpp` registers the prebuilt package for dynamic mode.
`lowering_engine.cpp` is the hardcoded dispatcher generated from the same JSON.

### `bucle gen init`

Schema-v2 submit-safe core:

```text
init/cmake/<lang>_init.cmake
```

Interface control panels, providers, and hardcoded lowering entry points are
protected handwritten inputs for schema-v2 languages. Legacy manifests still
emit guarded interface wrappers until their migration stages.

One-time scaffold files are generated only by:

```text
bucle bootstrap --language <lang>
```

They are emitted under `out/generated/languages/<lang>/bootstrap/` with their
final language-tree relative paths:

```text
bootstrap/interface/include/bucle/langs/<lang>/interface/provider_adapter.hpp
bootstrap/interface/include/bucle/langs/<lang>/interface/lowering_entrypoint.hpp
bootstrap/sem/include/bucle/langs/<lang>/sem/json_hooks.hpp
bootstrap/sem/src/json_hooks.cpp
bootstrap/lowering/src/dynamic_lowerer.cpp
bootstrap/lowering/src/lower_hooks.cpp
bootstrap/lowering/include/bucle/langs/<lang>/lowering/context.hpp
bootstrap/lowering/include/bucle/langs/<lang>/lowering/visitor_api.hpp
bootstrap/lowering/include/bucle/langs/<lang>/lowering/default_visitor.hpp
bootstrap/lowering/include/bucle/langs/<lang>/lowering/bir_lowerer.hpp
bootstrap/lowering/include/bucle/langs/<lang>/lowering/lower_hook_registry.hpp
bootstrap/lowering/include/bucle/langs/<lang>/lowering/postorder.hpp
```

The dedicated `bootstrap_files.json` inventory is separate from ordinary
`generated_files.json`. Existing destinations are skipped unless `--force` is
supplied. Use `--dry-run --force` to review overwrites.

### `bucle gen tools`

```text
tools/<lang>/cli/main.cpp
tools/<lang>/cli/args.hpp
tools/<lang>/cli/registry.hpp
tools/<lang>/cli/registry.cpp
tools/<lang>/commands/lex_command.hpp
tools/<lang>/commands/lex_command.cpp
tools/<lang>/commands/parse_command.hpp
tools/<lang>/commands/parse_command.cpp
tools/<lang>/commands/compile_command.hpp
tools/<lang>/commands/compile_command.cpp
```

### `bucle gen fmt`

```text
fmt/include/bucle/langs/<lang>/fmt/<lang>_formatter.hpp
fmt/include/bucle/langs/<lang>/fmt/<lang>_fmt_defaults.hpp
fmt/src/<lang>_formatter.cpp
fmt/src/<lang>_fmt_defaults.cpp
fmt/src/<lang>_fmt_init.cpp
```

## PASCALLI Map

PASCALLI uses a full semantic package and shared-op lowering.

### PASCALLI JSON Sources

| File | Purpose |
|---|---|
| `languages/pascalli/manifest.json` | Schema-v2 ownership, generator inputs, artifact policies, build inputs, composition entry points, pass aliases, default plan, and submit mappings. |
| `languages/pascalli/sem/pascalli_sem.json` | Declarative semantic passes and shared semantic op arguments. |
| `languages/pascalli/lowering/pascalli_lower.json` | AST-node to shared Tier A/Tier B lowering op mapping and runtime helper names. |

### PASCALLI Semantic Wiring

```text
pascalli_control_panel.cpp
-> register_pascalli_semantic_passes()
-> PascalliBuildScopesAST
-> PascalliCollectDeclsAST
-> PascalliResolveNamesAST
-> PascalliResolveBuiltinsAST
-> PascalliResolveTypesAST

module_resolution_pass.cpp static registrar
-> PascalliModuleResolutionAST
-> alias resolve-uses
```

Hardcoded semantics use the registered C++ passes. Dynamic semantics interpret
`pascalli_sem.json`, whose `extensions.bridgePasses` declares the handwritten
`resolve-uses` pre-package bridge so unit paths and imported scopes exist before
JSON name resolution.

Handwritten semantic files:

| File | Purpose |
|---|---|
| `languages/pascalli/sem/src/module_resolution_pass.cpp` | Unit file discovery, cycle detection, parsing, and imported-scope injection. |
| `languages/pascalli/sem/include/bucle/langs/pascalli/sem/module_resolution_pass.hpp` | Module-resolution declaration. |
| `languages/pascalli/sem/src/json_hooks.cpp` | PASCALLI semantic hook implementations and `registerSemStateHook` calls. |
| `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp` | Hook declarations. |

Generated semantic files are the four files emitted by `bucle gen sem`.

### PASCALLI Lowering Wiring

```text
pascalli_lower.json
-> generated package.cpp
   -> registerPrebuiltLoweringPackage("pascalli", ...)
-> generated lowering_engine.cpp
   -> shared bucle::lower::ops::impl_* calls

dynamic_lowerer.cpp
-> registerDynamicLowerer("pascalli", ...)
-> generic LoweringContext
-> LoweringInterpreter
-> shared impl_* calls

pascalli_control_panel.cpp
-> registerAstToBirLowerer("pascalli", lowering_entrypoint)
-> generated_lower_entry
-> generic LoweringContext
-> GeneratedLowerer
-> shared impl_* calls
```

PASCALLI currently needs no Tier C lowering dispatcher. Runtime names such as
`pascal_string_from_literal`, `pascal_string_eq`, builtin functions, set range
fill, I/O functions, and runtime init functions are Tier B JSON arguments.

Handwritten lowering/runtime files:

| File | Purpose |
|---|---|
| `languages/pascalli/lowering/src/dynamic_lowerer.cpp` | Registers the PASCALLI dynamic adapter. |
| `languages/pascalli/lowering/src/pascalli_runtime.cpp` | Registers LLVM runtime body materialization for PASCALLI. |
| `languages/pascalli/interface/src/lowering_entrypoint.cpp` | Calls generated hardcoded lowering. |
| `languages/pascalli/lowering/src/context.cpp` | Legacy visitor-path helper declarations. |
| `languages/pascalli/lowering/src/bir_lowerer.cpp` | Legacy handwritten visitor reference; compiled but not the active hardcoded entrypoint. |
| `languages/pascalli/lowering/src/lower_hooks.cpp` | Legacy/bootstrap hook surface. |

### PASCALLI CMake

`languages/pascalli/cmake/pascalli_init.cmake`:

* selects semantic files from `BUCLE_LANG_PASCALLI_SEM_ROOT`;
* selects generated or stable lowering `package.cpp` and
  `lowering_engine.cpp`;
* always compiles the handwritten context, legacy visitor, dynamic adapter,
  lower hooks, and `pascalli_runtime.cpp`;
* builds `bucle_lang_pascalli_provider_adapter`.

## BUBAS Map

BUBAS has one handwritten semantic safety filter, a generated semantic package,
and language-owned Tier C lowering.

### BUBAS JSON Sources

| File | Purpose |
|---|---|
| `languages/bubas/manifest.json` | Schema-v2 ownership, generator inputs, artifact policies, build inputs, composition entry points, and submit mappings. |
| `languages/bubas/sem/bubas_sem.json` | Name/type policy and the dynamic pre-package bridge; no declarative passes. |
| `languages/bubas/lowering/bubas_lower.json` | AST-node to Tier C/shared lowering op mapping. |

### BUBAS Semantic Wiring

`languages/bubas/sem/src/semantic_filter_pass.cpp` implements and registers
`bubas_semantic_filter`. It collects line, array, and `DEF FN` contracts before
postorder type/use validation and populates `types` plus `resolvedType`.

The protected handwritten control panel registers that factory name as the
complete hardcoded default plan. `bubas_sem.json` registers the same name as a
dynamic pre-package bridge and preserves its type facts across interpreter
reset. The JSON `passes` array remains empty because the two modes share the
same handwritten policy implementation.

### BUBAS Lowering Wiring

```text
bubas_lower.json
-> generated package.cpp
   -> registerPrebuiltLoweringPackage("bubas", ...)
-> generated lowering_engine.cpp
   -> bubas::lowering::ops::impl_* Tier C calls
   -> shared impl_lower_sequence_stmts call

generated lowering_registry.generated.cpp
-> registerDynamicLowerer("bubas", dynamic_lowerer.cpp adapter)
-> registerLanguageOpcodes("bubas", bubas_lower.json tierCOpcodes)
-> registerLangOpcodeDispatcher("bubas", dynamic_lowerer.cpp dispatcher)
-> registerBubasRuntime()

dynamic_lowerer.cpp
-> bubas::lowering::Context
-> LoweringInterpreter
-> Tier C dispatcher after generic dispatch

bubas_control_panel.cpp
-> registerAstToBirLowerer("bubas", lowering_entrypoint)
-> generated_lower_entry
-> bubas::lowering::Context
-> GeneratedLowerer
-> Tier C impl_* calls
```

Handwritten BUBAS lowering/runtime files:

| File | Purpose |
|---|---|
| `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp` | BUBAS context subclass with variable slots, arrays, strings, loops, and state-machine registers. |
| `languages/bubas/lowering/src/context.cpp` | BUBAS context implementation. |
| `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bubas_lower_ops.hpp` | Tier C op declarations. |
| `languages/bubas/lowering/src/bubas_lower_ops.cpp` | Tier C op implementations. |
| `languages/bubas/lowering/src/dynamic_lowerer.cpp` | Dynamic adapter and Tier C dispatcher. |
| `languages/bubas/lowering/src/bubas_runtime.cpp` | Linked LLVM runtime materializer registered with `registerLanguageRuntime`. |
| `languages/bubas/interface/src/lowering_entrypoint.cpp` | Calls generated hardcoded lowering. |
| `languages/bubas/lowering/src/lower_hooks.cpp` | Bootstrap hook surface. |
| `languages/bubas/runtime/bubas_rt.c`, `bubas_string_rt.c` | Runtime fragments in C, declared in `CMakeLists.txt` and registered by `bubas_runtime.cpp`. |

Generated lowering files are the four files emitted by `bucle gen lower`.

### BUBAS CMake

`languages/bubas/cmake/bubas_init.cmake`:

* selects generated or stable semantic package/pass products and always
  compiles the handwritten semantic filter;
* selects generated or stable lowering `package.cpp` and
  `lowering_engine.cpp`;
* always compiles the handwritten context, Tier C ops, dynamic adapter, lower
  hooks, and LLVM runtime materializer;
* builds `bucle_lang_bubas_provider_adapter`.

## BUCHAR Map

BUCHAR uses generated semantic passes and a language-owned Tier C lowering
context for its current statically typed core.

### BUCHAR JSON Sources

| File | Purpose |
|---|---|
| `languages/buchar/manifest.json` | Schema-v2 ownership, generated artifacts, build inputs, composition entry points, and submit mappings. |
| `languages/buchar/sem/buchar_sem.json` | Declarative scopes, declarations, name resolution, builtin binding, typing, and handwritten-hook dispatch. |
| `languages/buchar/lowering/buchar_lower.json` | AST-node hooks using shared and Tier-C language operations, including collection construction. |

Query current pass, hook, and Tier-C entry counts with
[Live Repository Inventory](../development/live_repository_inventory.md).

### BUCHAR Composition

```text
buchar_control_panel.cpp
-> generated semantic_registry.generated.cpp
   -> registerBucharSemExtensions()
-> generated semantic passes.cpp
   -> BucharBuildScopesAST ... BucharResolveTypesAST
-> generated lowering_registry.generated.cpp
   -> registerDynamicLowerer("buchar", buchar_dynamic_lower)
   -> registerLangOpcodeDispatcher("buchar", buchar_stmt_dispatcher)
   -> registerLanguageOpcodes("buchar", tierCOpcodes)
   -> registerBucharRuntime()
-> registerAstToBirLowerer("buchar", lowering_entrypoint)
```

Dynamic lowering constructs `bucle::langs::buchar::lowering::Context`, interprets the JSON
package, and dispatches Tier C expression and statement operations through the
BUCHAR supplemental dispatcher.
Hardcoded lowering constructs the same context type in generated
`lowering_engine.cpp` and calls the same language-owned op implementations
directly.

Current Tier C behavior includes program/declaration/function/sequence lowering,
unit-system scopes, tuple and aggregate paths, BUCHAR-specific call/member/
subscript/binary/identifier behavior, and list/set construction. Collection,
fixed-string, module-composite, and runtime-sized dynamic-array semantics are
shared by both paths through the same language-owned implementation functions.

### BUCHAR CMake

`languages/buchar/cmake/buchar_init.cmake` always compiles handwritten semantic
hooks, context, Tier C ops, dynamic adapter, lower hooks, runtime materializer,
and interface sources. Generated semantic package/pass files and generated
lowering package/engine files are selected independently from Dev or Stable
roots.

## New Language Agent Manual

Use this sequence when wiring semantic analysis and lowering for a new
language.

1. Add a schema-v2 `languages/<lang>/manifest.json` with canonical `inputs`,
   generated `artifacts`, protected `ownership`, explicit `composition`,
   `sem`, `lower`, `init`, `scaffold`, and `submit.artifacts` entries. Keep
   JSON contracts under the language tree.
2. Add `<lang>_sem.json`. Use shared semantic ops where possible. Add a
   handwritten semantic hook only when the declarative vocabulary cannot
   express the rule.
3. Add `<lang>_lower.json`. Classify each lowering operation before coding:
   Tier A shared, Tier B parameterized shared, or Tier C language-specific.
4. For Tier A, update shared declaration, implementation, validator,
   interpreter dispatch, generated emitter, JSON mapping, and parity tests
   together.
5. For Tier B, pass runtime names or policy parameters through JSON args. Do
   not hardcode a language runtime name in shared core.
6. For Tier C, add a language context subclass when state is language-specific.
   Implement ops under `languages/<lang>/lowering/`, then register validator
   allowlists and a dynamic dispatcher in the language dynamic adapter. Ensure
   the language supplement in `src/gen/emit_lower_package.cpp` emits direct
   hardcoded calls to the same Tier C ops and selects the context subclass.
7. Run `bucle gen sem --language <lang>` and
   `bucle gen lower --language <lang>`. Inspect generated package and engine
   output. Use targeted submit for a narrow change or `--what all` for a
   schema-v2 factory reset.
8. Run `bucle gen init --language <lang>` for ordinary integration wiring.
   For a newly created language only, run
   `bucle bootstrap --language <lang>` to create handwritten starting files.
9. Ensure the root `CMakeLists.txt` calls `bucle_add_language_frontend`, includes
   the language CMake fragment, builds the cut CLI if desired, and forces the
   provider-adapter OBJECT files into `bucle`.
10. Add a language runtime materializer under the language tree and register it
    with `registerLanguageRuntime` if lowering declares language runtime calls.
11. If a handwritten C++ semantic pass populates `sem::Context`, bridge it into
    dynamic semantics and preserve its fields across the interpreter reset.
12. Validate through the fused `bucle` CLI in both modes. Compare semantic
    dumps, BIR, LLVM IR, objects/executables, and stdout as applicable.

Do not:

* put language-specific state into generic `LoweringContext`;
* put language runtime helper bodies into shared `llvm_runtime.cpp`;
* add Tier C opcodes to shared validator allowlists;
* finish a fix only under `out/generated/`;
* run `bucle bootstrap --force` over an implemented language without reviewing
  `--dry-run --force` first;
* expose dynamic mode from a language cut CLI;
* validate only one pipeline mode.
