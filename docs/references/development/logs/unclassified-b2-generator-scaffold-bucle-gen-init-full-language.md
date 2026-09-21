<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# B2 — Generator scaffold: `bucle gen init` full language skeleton — complete

Six sub-phases (B2-1 through B2-6) delivered end-to-end.

**What was built:**

- `manifest.json`: `scaffold` section (`enabled`, `lowerContextComment`); `resolve-uses`
  added to `passAliases` and `defaultPassPlan`; `init-scaffold` submit artifact added.
- `InitEmitOptions`: `scaffoldEnabled` + `lowerContextComment` fields; `gen_command.cpp`
  reads `manifest.scaffold`.
- 12 new `.tpl` files under `src/gen/templates/init/`: two interface headers, two sem
  hooks stubs, two lowering source files, six lowering header stubs.
- `emit_init_wiring.cpp`: 12 new emit functions; submit-safe outputs stay under `init/`;
  bootstrap-only stubs (sem hooks, lowering headers) go under `init/scaffold/` so
  `--what init` never clobbers real implementations in existing language trees.
- cmake fragment: `if(EXISTS)` guards for `json_hooks.cpp` and
  `module_resolution_pass.cpp` added to `_SEM_SRCS` — auto-discovered at build time.
- `module_resolution_pass.cpp`: static auto-registrar eliminates explicit control-panel
  call; control panel is now fully manifest-driven.
- `ModuleResolutionPass` auto-register pattern enables clean generation of
  `pascalli_control_panel.cpp` from manifest alone.
- Submit workflow validated: `bucle gen init` + `bucle submit --what init` is safe for
  PASCALLI (does not clobber `json_hooks.cpp` or lowering headers).

**Validated:** Release build clean. `run_sem.py` → OK after each sub-phase.

**Remaining for future phases:** `visitor_api.hpp`, `default_visitor.hpp`,
`bir_lowerer.hpp` stubs enumerate no AST node types — a future `bucle gen ast`
extension could emit the visitor interface alongside the node headers (B3 territory).
Other passes.cpp manual rule bodies (set type, set literal, forward-declaration logic)
are candidates for future `json_hooks.cpp` migration.

---
