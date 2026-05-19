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

**Goal:** A `bucle gen tools` command (new gen mode) generates the per-language CLI tool
layer (`tools/<lang>/cli/main.cpp`, `args.hpp`, `registry.cpp/hpp`,
`tools/<lang>/commands/lex_command.cpp/hpp`, `parse_command.cpp/hpp`,
`compile_command.cpp/hpp`) from a `manifest.tools` section.

The `manifest.tools` section declares the binary name, tool namespace, and the list of
sub-commands with their CLI engine delegates. Compile command's `--emit` options and
any language-specific flags are declared in the manifest; the generator emits the
corresponding argument parser boilerplate.

This phase is explicitly deferred until B2 is complete and validated.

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
