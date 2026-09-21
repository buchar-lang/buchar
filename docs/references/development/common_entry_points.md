<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Common Entry Points

This page maps common development tasks to the source files that usually need
inspection first.

Related references:

* [AI Agent Session Bootstrap Router](agent_session_bootstrap_router.md)
* [Live Repository Inventory](live_repository_inventory.md)
* [Source of Truth Map](../architecture/source_of_truth_map.md)
* [Semantic and Lowering Wiring](../architecture/semantic_and_lowering_wiring.md)
* [Language Generation and Submit Contract](../architecture/language_generation_contract.md)
* [JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md)
* [Source Mode Reference](../language-integration/source_mode_reference.md)
* [Validation Commands](validation_commands.md)

## Build and Language Selection

| Task | Start Here | Notes |
| --- | --- | --- |
| Configure/build workflow | `CMakePresets.json` | Prefer the named presets over ad hoc build directories. |
| Target and source wiring | `CMakeLists.txt` | Look at `bucle_add_language_frontend`, `bucle_add_cut_cli`, and the `bucle` executable section. |
| Dev/Stable/Off source selection | `CMakeLists.txt`, `CMakePresets.json` | Parser/lexer source mode is controlled by `BUCLE_LANG_<LANG>_SOURCE`. |
| Language manifest paths | `languages/<lang>/manifest.json` | Manifest drives generation, submit, and dynamic package lookup. |

## CLI Entry Points

| Command | User Docs | Implementation |
| --- | --- | --- |
| `bucle lex` | `docs/cli/lex.md` | `src/tools/bucle/commands/lex_command.cpp`, `src/cli/cmd/lex_engine.cpp` |
| `bucle parse` | `docs/cli/parse.md` | `src/tools/bucle/commands/parse_command.cpp`, `src/cli/cmd/parse_engine.cpp` |
| `bucle compile` | `docs/cli/compile.md` | `src/tools/bucle/commands/compile_command.cpp`, `src/cli/cmd/compile_engine.cpp` |
| `bucle gen` | `docs/cli/gen.md` | `src/tools/bucle/commands/gen_command.*`, `src/gen/` |
| `bucle submit` | `docs/cli/submit.md` | `src/tools/bucle/commands/submit_command.*` |
| cut CLIs | `docs/cli/pascalli.md` and language tool trees | `languages/<lang>/tools/<lang>/` |

Cut CLIs are hardcoded language entry points. They must not expose dynamic
compile mode. Dynamic mode belongs to the fused `bucle` CLI.

## Frontend and Provider Wiring

| Task | Start Here | Notes |
| --- | --- | --- |
| Register language provider | `include/bucle/compiler/frontend/lang/provider_registry.hpp` | Provider adapters use `BUCLE_REGISTER_PROVIDER`. |
| Implement provider behavior | `include/bucle/compiler/frontend/lang/provider.hpp` | Provider supplies lexer spec, parser, AST registration, and parse entry points. |
| Register language init | `include/bucle/compiler/frontend/lang/language_init.hpp` | Init callbacks register passes, pass plans, and lowerers. |
| Pascalli provider | `languages/pascalli/interface/src/provider_adapter.cpp` | Complete provider example. |
| Pascalli control panel | `languages/pascalli/interface/src/pascalli_control_panel.cpp` | Complete language init example. |
| Buchar provider | `languages/buchar/interface/src/provider_adapter.cpp` | Current Buchar provider and control-panel style registration. |

## AST and Parser Work

| Task | Start Here | Notes |
| --- | --- | --- |
| Grammar behavior | `languages/<lang>/grammar/` | Canonical grammar inputs. |
| AST schema generation | `languages/<lang>/ast/<lang>_ast.json` | Generated AST source comes from the schema. |
| Parser/lexer generation | `src/gen/`, `src/tools/bucle/commands/gen_command.*` | Do not finish fixes only in generated parser/lexer files. |
| AST engine concepts | `docs/concepts/ast_engine.md`, `docs/concepts/ast_assembler.md` | Read before changing AST construction behavior. |

## Semantic Work

| Task | Start Here | Notes |
| --- | --- | --- |
| Semantic context fields | `include/bucle/compiler/sem/context.hpp` | New fields may require interpreter save/restore updates. |
| Semantic package model | `include/bucle/compiler/sem/package.hpp` | Shared package representation. |
| Dynamic interpreter | `src/compiler/sem/interpreter.cpp` | Executes semantic packages over AST. |
| Semantic validation | `src/compiler/sem/validator.cpp` | Rejects invalid package structure/opcodes. |
| Semantic execution bridge | `src/compiler/sem/execution.cpp` | Registers C++ AST bridge passes before dynamic interpretation. |
| Semantic code generation | `src/gen/emit_sem_passes.cpp` | Hardcoded C++ generation path. |
| Pascalli semantic policy | `languages/pascalli/sem/` | Language-specific semantic source and generated artifacts. |

When adding a pass or fact, preserve dynamic and hardcoded parity by design.

## AST-to-BIR Lowering Work

| Task | Start Here | Notes |
| --- | --- | --- |
| Lowering package model | `include/bucle/compiler/dyn-lower/package.hpp` | Package-level node hook representation. |
| Dynamic lowering interpreter | `src/compiler/dyn-lower/interpreter.cpp` | Executes lowering opcodes. |
| Lowering validation | `src/compiler/dyn-lower/validator.cpp` | Declares legal dynamic lowering opcodes. |
| Shared lowering ops | `include/bucle/compiler/lowering/ops/lower_ops.hpp`, `src/compiler/lowering/ops/lower_ops.cpp` | Shared behavior used by dynamic and generated paths. |
| Hardcoded lowering generation | `src/gen/emit_lower_package.cpp` | Emits generated C++ lowering calls. |
| Pascalli lowering policy | `languages/pascalli/lowering/` | Current full language example. |
| BUBAS Tier C lowering policy | `languages/bubas/lowering/` | Language-owned context, op implementations, validator registration, dispatcher, and runtime materializer. |
| BUCHAR Tier C lowering policy | `languages/buchar/lowering/` | Language-owned typed context, statement ops, dispatcher, and runtime materializer. |

Adding a lowering opcode is an atomic multi-file change. See
[Lowering Dynamic/Hardcoded Parity](../lowering/lowering_dynamic_hardcoded_parity.md).

## BIR and LLVM Work

| Task | Start Here | Notes |
| --- | --- | --- |
| BIR data model | `include/bucle/compiler/bir/` | Module, function, block, type, value, instruction, builder. |
| BIR implementation | `src/compiler/bir/` | Builder, printer, verifier. |
| BIR to LLVM | `src/compiler/lowering/bir_to_llvm.cpp` | Type, function, block, and instruction lowering. |
| Runtime helpers | `src/compiler/backend/runtime/llvm_runtime.cpp` | Lazy LLVM runtime materialization. |
| Object/exe emission | `src/compiler/backend/llvm/pipeline.cpp` | LLVM target setup, output emission, LLD link invocation. |
| Compile orchestration | `src/cli/cmd/compile_engine.cpp` | End-to-end compile path and unit-module handling. |

Keep language policy before BIR where possible. LLVM lowering should realize
BIR meaning, not reinterpret source-language semantics.

## Test and Harness Entry Points

| Purpose | Path |
| --- | --- |
| Language harness docs | `tests/harness/README.md` |
| Unified language control panel | `python tests/harness/test.py run <language> <frontend|compile> --build dev` |
| Campaign check | `python tests/harness/test.py run <language> compile --strategy campaign --parity-case <case> --jobs auto --build dev` |
| Timing diagnostics | `python tests/harness/test.py diagnose --build dev` |
| Pascalli direct parity compatibility entry | `tests/harness/python/run_sem.py` |
| Pascalli direct golden compatibility entry | `tests/harness/python/update_golden_sem.py` |
| Shared harness implementation | `tests/harness/bucle_harness/` |
| BUBAS compatibility wrappers | `tests/bubas/harness/` |
| BUCHAR compatibility entry | `tests/buchar/harness/run_compile.py` |
| Windows scripts | `src/scripts/windows/`, `tests/buchar/scripts/windows/` |

Use the narrowest harness that covers the modified pipeline stage first, then
broaden when the change touches shared infrastructure.

Query current case counts, markers, highest numbers, and JSON inventories with
[Live Repository Inventory](live_repository_inventory.md).
