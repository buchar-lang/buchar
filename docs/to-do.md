# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### Semantic generation

* Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

Roadmap phases L1–L8 in dependency order.
Each phase touches the same four layers: grammar → AST → semantic passes → lowering.

---

#### L1 — Mutable strings and ARC *(complete — see `done.md`)*

---

#### L3 — Pointer types *(complete — see `done.md`)*

---

#### L4 — Enumeration types + ordinal integer subtypes + char *(complete — see `done.md`)*

---

#### L5 — Subrange types *(complete — see `done.md`)*

---

#### L6 — Procedure variables and forward declarations *(complete — see `done.md`)*

---

#### L7 — Set types *(complete — see `done.md`)*

---

#### L9 — Unit imports via `uses` clause (Option 2 / Stage 1) *(complete — see `done.md`)*

---

#### L9b — Unit imports, Stage 2: `unit`/`interface`/`implementation`/`initialization`/`finalization` *(complete — see `done.md`)*

---

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

* Nested procedure declarations inside a procedure body.
* Static link (parent frame pointer) passed as hidden first argument.
* Access to enclosing scope variables through the static link.
* Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCLE infrastructure phases

---

#### B0 — ARC framework (BUCLE shared infrastructure) *(complete — see `done.md`)*

---

#### B1 — Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized (current model,
implemented via `llvm_runtime.cpp`) or is externalized as a separately compiled
and linked library. Decision must account for PASCALLI distribution and the
longer-term BUCHAR deployment model.

---

#### B2 — Generator scaffold: extend `bucle gen init` to full language skeleton *(complete — see `done.md`)*

---

#### B3 — CLI tool scaffold (`bucle gen tools`)

**Goal:** `bucle gen tools --language <lang>` generates all 10 per-language CLI tool
files from `manifest.tools`. Every file is pure boilerplate derivable from the language
name and binary name — no hand-editing required after generation. `bucle submit
--language <lang> --what tools` is always safe.

**Design decisions (locked):**

* `tools` is a new gen mode alongside lex/parser/ast/sem/lower/init — handled via
  `sub = "tools"` in `gen_command.cpp`; `--tools ON|OFF` override also supported.
* CMakeLists.txt requires **no changes**: `bucle_add_cut_cli` already globs
  `tools/${L}/cli/*.cpp` and `tools/${L}/commands/*.cpp`.
* Emit kinds (`ll`, `bc`, `obj`, `exe`) are **hardcoded in the template** — same for all
  BUCLE languages; no manifest declaration needed.
* `manifest.tools.binaryName` is the only language-specific datum; all other values
  (`namespace`, class prefix, include paths) derive from `language`.
* Submit artifact: `"tools": { "from": "tools", "to": "tools" }` — new entry in
  manifest `submit.artifacts`.
* New emitter: `src/gen/emit_tools.cpp` + `include/bucle/gen/emit_tools.hpp`, with
  `ToolsEmitOptions` / `ToolsEmitResult` structs.

**Template inventory — 10 new `.tpl` files under `src/gen/templates/tools/`:**

| Template | Emits |
| --- | --- |
| `main.tpl` | `tools/{{LANG}}/cli/main.cpp` |
| `args_header.tpl` | `tools/{{LANG}}/cli/args.hpp` |
| `registry_header.tpl` | `tools/{{LANG}}/cli/registry.hpp` |
| `registry_impl.tpl` | `tools/{{LANG}}/cli/registry.cpp` |
| `lex_command_header.tpl` | `tools/{{LANG}}/commands/lex_command.hpp` |
| `lex_command_impl.tpl` | `tools/{{LANG}}/commands/lex_command.cpp` |
| `parse_command_header.tpl` | `tools/{{LANG}}/commands/parse_command.hpp` |
| `parse_command_impl.tpl` | `tools/{{LANG}}/commands/parse_command.cpp` |
| `compile_command_header.tpl` | `tools/{{LANG}}/commands/compile_command.hpp` |
| `compile_command_impl.tpl` | `tools/{{LANG}}/commands/compile_command.cpp` |

**manifest.json additions (`tools` section):**

```json
"tools": {
  "enabled": true,
  "binaryName": "pascalli",
  "outRoot": "out/generated/languages/pascalli/tools"
}
```

**Sub-phases:**

##### B3-1 — manifest.json + `ToolsEmitOptions` + gen_command.cpp wiring

Add `tools` section to `languages/pascalli/manifest.json`.
Add `ToolsEmitOptions` / `ToolsEmitResult` to `include/bucle/gen/emit_tools.hpp`.
Register `tools` mode in `gen_command.cpp` (read manifest, populate options, call emitter).
Build: no new output yet — confirms the wiring compiles.

##### B3-2 — New emitter: `emit_tools.cpp`

Create `src/gen/emit_tools.cpp`. Implement output-dir creation and the dispatch loop
that calls each per-file emit function. Add to the `bucle_cppgen` CMake target.
No templates yet — all emit functions return placeholder strings. Build confirms linkage.

##### B3-3 — Templates: boilerplate infrastructure (main, args, registry)

Add `main.tpl`, `args_header.tpl`, `registry_header.tpl`, `registry_impl.tpl`.
Implement four emit functions in `emit_tools.cpp`.
Build + `bucle gen tools --language pascalli` → inspect the four generated files.

##### B3-4 — Templates: lex and parse commands

Add `lex_command_header.tpl`, `lex_command_impl.tpl`, `parse_command_header.tpl`,
`parse_command_impl.tpl`.
Implement four more emit functions.
Build + gen + inspect. Confirm generated lex/parse commands match current canonical files.

##### B3-5 — Templates: compile command (most complex)

Add `compile_command_header.tpl` and `compile_command_impl.tpl`.
Emit kinds (`ll`, `bc`, `obj`, `exe`) hardcoded in the template.
Implement the two emit functions.
Build + gen + inspect. Confirm generated compile command matches current canonical file.

##### B3-6 — Submit wiring + end-to-end validation

Add `"tools": { "from": "tools", "to": "tools" }` to manifest submit artifacts.
Run `bucle gen tools --language pascalli` + `bucle submit --language pascalli --what tools`.
Confirm submitted files replace canonical tools with identical content.
Full build + `run_sem.py` + smoke-test: `pascalli lex`, `pascalli parse`, `pascalli compile` all work.

---

### BUCHAR preparation

* ARC framework (B0) is the primary shared infrastructure step toward BUCHAR.
  BUCHAR object types will register with `bucle_arc_register_type` the same way
  Pascalli strings do in L1b.
* Identify which Pascalli semantic/lowering helpers are genuinely language-agnostic
  and can be promoted to shared BUCLE infrastructure.
* Design a clearer long-term runtime ABI naming and ownership strategy (see B1).

---

## Notes

* PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* The `run_sem.py` harness is the gating validation path for any lowering change.
* Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
* Correct sem harness: `python tests/harness/python/run_sem.py`
* Correct test cases root: `tests/pascalli/sem/`
* Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
