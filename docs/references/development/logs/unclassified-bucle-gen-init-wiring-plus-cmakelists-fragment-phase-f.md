<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle gen init` — wiring + CMakeLists fragment — Phase F-4.C

Added `bucle gen init --language <lang>` as the final piece of the Path A
infrastructure refactor. The command generates all language wiring C++ and the
per-language CMake fragment from manifest + JSON contracts.

New files:

- `include/bucle/cppgen/emit_init_wiring.hpp` — `InitEmitOptions`, `InitEmitResult`, declaration
- `src/core/cppgen/emit_init_wiring.cpp` — four generators:
  - `emit_control_panel` → `<lang>_control_panel.cpp` (pass aliases + plan from manifest)
  - `emit_provider_adapter` → `provider_adapter.cpp` (lexer/parser/AST wiring from manifest)
  - `emit_lowering_entrypoint` → `lowering_entrypoint.cpp` (calls `generated_lower_entry`)
  - `emit_cmake_fragment` → `cmake/<lang>_init.cmake` (per-language provider-adapter block)
- Added to `bucle_cppgen` target in `CMakeLists.txt`

`gen_command.cpp` changes:

- Added `init` to the subcommand recognition list
- Added `--init ON|OFF` CLI flag
- Added `wantInit` flag with subcommand default and override logic
- Added `INIT GENERATION` block that loads manifest `init` section and calls `emit_init_wiring`

`manifest.json` additions:

- `init` section with `passAliases` and `defaultPassPlan`
- `submit.artifacts.init = { "from": "init", "to": "." }` — maps to root of `languages/pascalli/`

`CMakeLists.txt` root change:

- Replaced the 75-line inline `if(TARGET bucle_lang_pascalli) ... endif()` block with:
  `include("${BUCLE_LANG_DIR}/pascalli/cmake/pascalli_init.cmake" OPTIONAL)`
- The generated cmake fragment is a complete, self-contained equivalent that
  the cmake fragment generator produces from the language name alone.

Submitted: `bucle submit --language pascalli --what init --clean=false`
Files promoted: `languages/pascalli/interface/src/` (3 files) + `languages/pascalli/cmake/`

Validated: zero-warning release build; `run_sem.py` → OK (23 tests).
Verified: `lowering_entrypoint.cpp` calls `generated_lower_entry` — no `BirLowererVisitor`,
no `runLoweringPipeline`, no interpreter reference.

**F-4 complete.** The BUCLE middle-end refactor (Path A, Phases F-1 through F-4.C) is done.
Adding a new language now requires only `.bgsyn` + `*_ast.json` + `*_sem.json` +
`*_lower.json` + manifest `init` section. All C++ is generated.
