# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### Gen infrastructure: `{{key}}` template substitution (F-5)

Consolidate duplicated helpers and move fixed scaffold text from raw `os << "..."` chains
to editable `.tpl` files with `{{KEY}}` substitution rendered at emission time via a new
`tpl_render` utility (Option A: free function + `initializer_list<TplVar>`; vector overload
for conditional population).

**Part 1 — Phases 1 + 2 (commit boundary)**

- Phase 1: Add `include/bucle/gen/tpl_render.hpp` + `src/gen/tpl_render.cpp` (`TplVar` struct,
  two `tpl_render` overloads); add `include/bucle/gen/gen_common.hpp` + `src/gen/gen_common.cpp`
  consolidating `to_public_include_path`, `ns_open`/`ns_close`, `cxx_escape`, `cxx_string_literal`,
  `sanitize_ident`, `make_guard`; wire both into `bucle_cppgen` in `CMakeLists.txt`; add
  `CONFIGURE_DEPENDS` to the template GLOB; remove all in-emitter duplicates.
- Phase 2: Add `src/gen/templates/common/file_banner.tpl`, `file_banner_generated.tpl`,
  `guard_open.tpl`, `guard_close.tpl`; migrate all 7 emitters from raw banner/guard writes to
  `tpl_render` calls; remove all local `emit_banner()` helpers.

**Part 2 — Phases 3 + 4 + 5 (commit boundary)**

- Phase 3: Add `src/gen/templates/parser/scaffold_class.tpl` + `scaffold_methods.tpl` (keys:
  `{{CLASS}}`, `{{START_RULE}}`); reduce `emit_code_parser.cpp` by ~200 lines.
- Phase 4: Add `src/gen/templates/ast/field_descriptor_{string,bool,double,int64}.tpl` (key:
  `{{FIELD_REF}}`); replace scalar descriptor `if/else if` chain in `emit_ast_nodes.cpp`.
- Phase 5: Add `src/gen/templates/init/{control_panel,provider_adapter,lowering_entrypoint}.tpl`;
  migrate `emit_init_wiring.cpp` structural boilerplate; conditional logic (pass aliases loop,
  defaultPlan loop) stays C++.

Validation: release build clean + `python tests/harness/python/run_sem.py` passes after each part.

---

### Semantic generation

* Thread identifier case-sensitivity policy from language manifests into shared semantic helpers so Pascalli can switch to case-insensitive handling without semantic-pass rewrites.
* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

### Pascalli language completeness

* `readln(s)` / var-parameter form — grammar gap: bare `P` (no parens) in
  statement position fails to parse (`<after_ident_statement_forking>` has no
  empty alternative). Requires a grammar addition and semantic disambiguation.
* Richer string semantics.
* Fuller boolean operator coverage (short-circuit `and`/`or`).
* Decide whether the runtime stays LLVM-materialized or is externalized as a separately built library.

### BUCHAR preparation

* Keep BUCLE architecture changes open for BUCHAR reuse.
* Identify which Pascalli semantic/lowering helpers are genuinely language-agnostic and can be promoted to shared BUCLE infrastructure.
* Design a clearer long-term runtime ABI naming and ownership strategy.

---

## Notes

* PASCALLI remains the active proving ground; work done here should prepare reusable infrastructure for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* The `run_sem.py` harness is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
* Correct test cases root: `tests/pascalli/sem/`
* Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit if a second tool is added.
