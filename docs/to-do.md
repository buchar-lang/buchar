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

  Known limitation accepted for L1b: string temporaries produced by
  `pascal_string_from_literal`, `Concat`, and `Copy` that are not stored
  in a named variable carry one unbalanced reference and leak. Eliminating
  this requires an ownership-tracking pass (deferred beyond L1b).

  **Sub-phases:**

  * **L1b-1 — Runtime: string ARC integration** *(complete — see `done.md`)*

  * **L1b-2 — Startup wiring**
    `src/compiler/lowering/ops/lower_ops.cpp`, `impl_lower_program`:
    before lowering declarations, emit `call void @pascal_strings_init()`
    so the string type is registered before any PascalString is allocated.

  * **L1b-3 — Assignment lowering**
    `src/compiler/lowering/ops/lower_ops.cpp`, `impl_lower_assign` String
    LHS intercept: replace `free(old) + copy_heap(rhs) + store` with:
    `ArcRetain(rhs)` → `ArcRelease(old)` → `store`. Uses `C.B.arc_retain`
    and `C.B.arc_release` BIR builder methods (from B0-2).

  * **L1b-4 — Scope-exit cleanup**
    `src/compiler/lowering/ops/lower_ops.cpp` — two sites:

    — `impl_lower_program`: before the final `ret_i32(0)`, emit
    `ArcRelease` for every string-typed variable slot in `C.slots`.

    — `impl_lower_routine_decl`: before emitting the function return,
    emit `ArcRelease` for every string-typed local variable slot in
    `C.slots`. The `C.resultSlot` for a string-returning function is
    NOT released (ownership transferred to caller).

  * **L1b-5 — Golden tests**
    Write `tests/pascalli/sem/string_aliasing/main.pas`:
    `s := 'hello'; t := s; Insert(' world', s, 6); writeln(s); writeln(t);`
    Expected: both lines print `hello world` (Insert mutates the shared
    backing buffer; visible through both variables).
    Force-refresh all string golden tests (IR changes). `run_sem.py` → OK.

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

#### B0 — ARC framework (BUCLE shared infrastructure) *(complete — see `done.md`)*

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
