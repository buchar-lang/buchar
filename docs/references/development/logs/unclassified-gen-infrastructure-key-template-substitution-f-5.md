<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Gen infrastructure: `{{key}}` template substitution — F-5

Introduced `tpl_render` (Option A: `initializer_list<TplVar>` + `vector<TplVar>` overload) and
`gen_common` (consolidating six helpers copy-pasted across seven emitters), then moved all fixed
scaffold text from raw `os << "..."` chains to editable `.tpl` files with `{{KEY}}` substitution.

**F-5 Part 1 — Phases 1 + 2** (commit: BUCLE/GEN: Introduce tpl_render + gen_common; migrate all
emitters to shared helpers)
- `include/bucle/gen/tpl_render.hpp` + `src/gen/tpl_render.cpp`: `TplVar` struct, two overloads.
- `include/bucle/gen/gen_common.hpp` + `src/gen/gen_common.cpp`: `to_public_include_path`,
  `ns_open`/`ns_close`, `cxx_escape`, `cxx_string_literal`, `sanitize_ident`, `make_guard`.
- CMakeLists.txt: added new sources; added `CONFIGURE_DEPENDS` to template GLOB.
- 4 common templates: `file_banner.tpl`, `file_banner_generated.tpl`, `guard_open.tpl`,
  `guard_close.tpl`.
- All 7 emitters migrated: duplicate helpers removed, banner/guard writes → `tpl_render` calls.
  Net: −251 lines.

**F-5 Part 2 — Phases 3 + 4 + 5**
- Phase 3: `parser/scaffold_class.tpl` + `parser/scaffold_methods.tpl` (keys: `{{CLASS}}`,
  `{{START_RULE}}`). `emit_code_parser.cpp` reduced by ~200 lines of inline string streaming.
- Phase 4: `ast/field_descriptor_{string,bool,double,int64}.tpl` (keys: `{{FIELD_NAME}}`,
  `{{FIELD_REF}}`). 70-line `if/else if` chain in `emit_scalar_descriptor` → 4-line dispatch.
- Phase 5: `init/control_panel_preamble.tpl`, `control_panel_postamble.tpl`,
  `provider_adapter.tpl`, `lowering_entrypoint.tpl` (key: `{{LANG}}` + adapter keys).
  `emit_init_wiring.cpp` structural boilerplate replaced; conditional pass-alias and
  defaultPlan loops remain C++.
- 18 templates total embedded; `run_sem.py` → OK; release build clean.
