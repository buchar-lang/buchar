<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# B3 — CLI tool scaffold: `bucle gen tools` — complete

Six sub-phases (B3-1 through B3-6) delivered end-to-end.

**What was built:**

- `manifest.json`: `tools` section (`enabled`, `binaryName`, `outRoot`); `tools` submit
  artifact (`from: "tools", to: "tools"`).
- `emit_tools.hpp`: `ToolsEmitOptions` / `ToolsEmitResult` / `emit_tools` declaration.
- `emit_tools.cpp`: 10 emit functions (main, args, registry ×2, lex/parse/compile ×2
  each) wired to 10 `.tpl` files; creates `cli/` and `commands/` output dirs.
- 10 new templates under `src/gen/templates/tools/`: `main.tpl` (3 substitution
  variables), `args_header.tpl` and `registry_*.tpl` (pure boilerplate, no variables in
  body), `lex_command_*.tpl`, `parse_command_*.tpl`, `compile_command_*.tpl` (emit kinds
  `ll/bc/obj/exe` hardcoded — same for all BUCLE languages).
- `gen_command.cpp`: `tools` subcommand + `--tools ON|OFF` override wired.
- CMakeLists.txt: `emit_tools.cpp` added to `bucle_cppgen`.
- Submitted: all 10 canonical `languages/pascalli/tools/` files are now generated.

**Validated:** Full rebuild after submit. `run_sem.py` → OK. Smoke-test: `pascalli lex`,
`pascalli parse`, `pascalli compile --emit ll` all produce correct output.

---
