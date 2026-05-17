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

#### L1 — Mutable strings and ARC

Staged in three phases. B0 (ARC framework, BUCLE-level) is a shared prerequisite
for L1b; see BUCLE infrastructure phases below.

* **L1a — String representation + `Insert`/`Delete` (copy-on-assign)** *(complete — see `done.md`)*

* **B0 — ARC framework** — see BUCLE infrastructure phases below; prerequisite for L1b.

* **L1b — Strings on ARC**
  Replaces copy-on-assign with `Op::ArcRetain` / `Op::ArcRelease`. Strings
  registered with the ARC type registry at program startup. Assignment = retain
  (no copy); scope-exit = release. Same L1a golden tests must still pass.
  New test `string_aliasing` verifies shared-backing semantics (two variables,
  one backing buffer; mutation visible through both).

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

#### B0 — ARC framework (BUCLE shared infrastructure)

Reusable reference-counting runtime. No language uses it until L1b; B0 must
complete before L1b begins.

Object layout: `[BucleArcHeader][payload]` — user code holds a pointer to
payload; the ARC runtime steps back `sizeof(BucleArcHeader)` to reach the header.

```cpp
BucleArcHeader { uint64_t refcount; uint32_t type_id; uint32_t flags; }
```

`flags` is reserved for weak-ref, pinned, and future GC bits.

Open type descriptor (`BucleArcTypeDesc`): `typeName`, `payloadSize`, plus four
optional function-pointer slots (`destructor`, `copy`, `trace`, `repr`);
null = not implemented.

Runtime API: `bucle_arc_register_type`, `bucle_arc_alloc`, `bucle_arc_retain`,
`bucle_arc_release`; introspection: `bucle_arc_type_id`, `bucle_arc_refcount`,
`bucle_arc_type_desc`.

Atomicity isolated behind a single internal increment/decrement function;
replacing it with `std::atomic` later requires changing that one function only.

BIR ops: `Op::ArcRetain`, `Op::ArcRelease`.

New files: `include/bucle/runtime/arc.hpp`,
`src/compiler/backend/runtime/arc.cpp`.
Lowering cases for both new BIR ops added to `lower_ops.cpp`.

---

#### B1 — Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized (current model,
implemented via `llvm_runtime.cpp`) or is externalized as a separately compiled
and linked library. Decision must account for PASCALLI distribution and the
longer-term BUCHAR deployment model.

---

#### B2 — Generator scaffold (`bucle gen init`)

Introduce a `bucle gen init` subcommand (or `--what init` mode) that generates
all canonical language scaffold files from templates driven by `manifest.json`.
Goal: make `--clean` safe unconditionally — every file in a language tree is
either produced by `gen` or by `gen init`, so nothing is silently deleted.

The manifest must capture enough metadata (language namespace, CLI name, lowering
entry points, runtime hook list) to drive scaffold templates. Generator emitter
templates in `src/gen/templates/` are the natural home for the scaffold text.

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
