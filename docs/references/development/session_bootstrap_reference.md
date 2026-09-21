<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Session Bootstrap Reference

> Superseded as the mandatory agent entry point by
> [`agent_session_bootstrap_router.md`](agent_session_bootstrap_router.md).
> This page remains a detailed human reference. Agents should select one router
> row and query canonical source instead of reading this page by default.

Use [Live Repository Inventory](live_repository_inventory.md) for current test,
JSON, manifest, preset, selector, and working-tree facts.

Use this page as a short orientation before changing BUCLE compiler
infrastructure.

## Pipeline

```text
source text
-> AST
-> sem::Context
-> BIR
-> LLVM IR
-> object / executable
```

## Before Editing

Read the reference page for the layer you are about to touch:

* architecture and source modes for pipeline or build wiring
* frontend references for grammar, parser, AST, or node registration
* semantic references for passes, `sem::Context`, packages, and hooks
* lowering references for AST-to-BIR package or hardcoded lowerer work
* BIR references for module, function, type, value, builder, and printer work
* LLVM references for BIR-to-LLVM, runtime, object, executable, and unit linkage

For generated outputs, read
[Language Generation and Submit Contract](../architecture/language_generation_contract.md)
and [JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md)
before editing or submitting. Use
[Regeneration Workflow](regeneration_workflow.md) for the task sequence.

## Source-of-Truth Rules

Generated development outputs under `out/generated/` are not canonical. A fix
proven there must be moved to the generator path or source input, then
regenerated.

Build artifacts under `out/build/` must not be edited.

## Main Areas

* `docs/cli/` - command behavior
* `docs/concepts/` - design rationale
* `docs/references/` - contracts and lookup references
* `include/` - public headers
* `src/` - BUCLE implementation
* `languages/` - language trees
* `tests/` - harnesses and regression tooling

## Common First Files

| Task | First Files |
| --- | --- |
| compile pipeline | `src/cli/cmd/compile_engine.cpp`, `docs/cli/compile.md` |
| language provider | `include/bucle/compiler/frontend/lang/provider.hpp`, `languages/<lang>/interface/src/provider_adapter.cpp` |
| semantic context | `include/bucle/compiler/sem/context.hpp`, `src/compiler/sem/interpreter.cpp` |
| dynamic semantic packages | `include/bucle/compiler/sem/package.hpp`, `src/compiler/sem/validator.cpp` |
| lowering package | `include/bucle/compiler/dyn-lower/package.hpp`, `src/compiler/dyn-lower/interpreter.cpp` |
| BIR construction | `include/bucle/compiler/bir/`, `src/compiler/bir/` |
| LLVM emission | `src/compiler/lowering/bir_to_llvm.cpp`, `src/compiler/backend/llvm/pipeline.cpp` |
| generation | `src/tools/bucle/commands/gen_command.*`, `src/gen/` |

## Preferred Validation

Use the existing Windows CMake presets and the narrowest relevant CLI or test
path first.

Default development presets:

* configure: `llvm-mingw-release-dev`
* build: `build-llvm-mingw-release-dev`

For parity-sensitive semantic and lowering changes, validate both dynamic and
hardcoded paths through `bucle`, not through language-specific cut CLIs.

## Fast Validation Map

| Change Type | Narrow Validation |
| --- | --- |
| docs only | `python tests/docs/validate_agent_docs.py`; `git diff --check` |
| lexer/parser | `bucle lex` or `bucle parse` for the affected language |
| PASCALLI semantic/lowering | `bucle compile --print-sem` and `python tests/harness/test.py run pascalli compile --strategy parity --filter <case> --build dev` |
| BUBAS lowering/runtime | `python tests/harness/test.py run bubas compile --strategy parity --filter <case> --build dev` |
| BUCHAR semantic/lowering/runtime | `python tests/harness/test.py run buchar compile --strategy parity --filter <case> --build dev` |
| generic lowering | `bucle compile --print-bir --emit bir` and the affected language parity harness |
| BIR-to-LLVM | `bucle compile --emit ll` |
| object/linking | `bucle compile --emit obj` or `--emit exe` |
| generated output | regenerate, submit targeted artifact if needed, rebuild, then run the narrow harness |

See [Validation Commands](validation_commands.md) for concrete commands.

## Parity Reminder

Dynamic and hardcoded paths must produce identical operational results and
identical generated artifacts for the covered pipeline stage. A fix that only
works in one path is incomplete unless the task explicitly documents an
unsupported current limitation.

## Full Regeneration Validation Sequence (GEN-8)

Run this sequence after any change to a generator, JSON contract, or language
source file to verify the stable tree remains consistent with gen output.

```bash
python tests/harness/python/check_regen_idempotence.py
```

The script runs two full gen + submit cycles per language and verifies:

1. **Idempotence (cycle 1 == cycle 2):** the generator produces byte-identical
   output across consecutive runs — proves no non-determinism.
2. **Dev/Stable equivalence:** every safe-artifact file in `out/generated/`
   matches its submitted counterpart in `languages/` — proves the stable tree
   reflects the current generator state.

Safe artifacts submitted per language:

| Language | Submitted artifacts |
| --- | --- |
| PASCALLI | `all` (schema-v2 factory reset) |
| BUBAS | `all` (schema-v2 factory reset) |
| BUCHAR | `all` (schema-v2 factory reset) |

Bootstrap scaffold files are generated only by `bucle bootstrap` into a
separate inventory.
