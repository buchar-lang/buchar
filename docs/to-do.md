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

**Design constants** (settled in planning):

* Object layout: `[BucleArcHeader][payload]` — user code holds a pointer to
  payload; the ARC runtime steps back `sizeof(BucleArcHeader)` to reach the header.
* `BucleArcHeader { uint64_t refcount; uint32_t type_id; uint32_t flags; }` (16 bytes).
  `flags` reserved for weak-ref, pinned, future GC bits.
* Open type descriptor (`BucleArcTypeDesc`): `typeName`, `payloadSize`, plus four
  optional function-pointer slots (`destructor`, `copy`, `trace`, `repr`);
  null = not implemented.
* Atomicity isolated behind two internal helpers `arc_rc_inc` / `arc_rc_dec`;
  plain `++`/`--` now; swapping for `std::atomic_ref` later touches only those helpers.
* Runtime stays LLVM-materialized (consistent with L1a strings); B1 will decide
  whether to externalize. No new CMake source target for B0.

**Sub-phases:**

* **B0-1 — API header** *(complete — see `done.md`)*

* **B0-2 — BIR ops**
  `include/bucle/compiler/bir/instruction.hpp` — add `Op::ArcRetain`, `Op::ArcRelease`
  to the `Op` enum (after `Dispose`).
  `include/bucle/compiler/bir/builder.hpp` — declare:
  `ValueId arc_retain(ValueId ptr)` and `void arc_release(ValueId ptr)`.
  `src/compiler/bir/builder.cpp` — implement both (emit `Op::ArcRetain` / `Op::ArcRelease`
  with `hasResult = true` / `false` respectively; operand = ptr).
  `src/compiler/bir/printer.cpp` — add name cases: `"arc.retain"`, `"arc.release"`.
  `src/compiler/bir/verifier.cpp` — add verification cases parallel to `Op::Dispose`
  (single pointer operand; `ArcRetain` has a result, `ArcRelease` does not).

* **B0-3 — BIR → LLVM lowering**
  `src/compiler/lowering/bir_to_llvm.cpp` — add cases for `Op::ArcRetain` and
  `Op::ArcRelease`. Each emits a call to the corresponding external function declared
  in the module (`bucle_arc_retain(ptr) -> ptr` and `bucle_arc_release(ptr) -> void`).
  Pattern matches the existing `Op::New` / `Op::Dispose` handling.

* **B0-4 — Runtime materialization**
  `src/compiler/backend/runtime/llvm_runtime.cpp` — add materializers for all six
  public functions plus the internal type registry. Implementation details:
  — Type registry: global static array `[64 x { i32 size, ptr destructor, ptr copy,
    ptr trace, ptr repr, ptr name }]` and a `i32` count; both emitted as
    `GlobalVariable` with `InternalLinkage`.
  — `bucle_arc_register_type(ptr desc) -> i32`: stores `desc` fields into registry slot,
    returns and increments count. Called once per type at program startup.
  — `bucle_arc_alloc(i32 type_id) -> ptr`: `malloc(16 + payloadSize)`, writes header
    (refcount=1, type_id, flags=0), returns pointer to payload (header+16).
  — `bucle_arc_retain(ptr userPtr) -> ptr`: null-safe; GEP back 16 bytes to header,
    `arc_rc_inc`; returns userPtr. `arc_rc_inc` = plain `++refcount` behind a helper.
  — `bucle_arc_release(ptr userPtr) -> void`: null-safe; GEP back 16 bytes to header,
    `arc_rc_dec`; if zero: load destructor from registry, call it with payload ptr,
    `free(header)`.
  — Introspection: `bucle_arc_type_id`, `bucle_arc_refcount`, `bucle_arc_type_desc`
    each step back 16 bytes and load the relevant header field or registry entry.
  All six + registry added to `materializeBuiltinRuntime`.

* **B0-5 — Validation**
  Build must be clean. BIR printer round-trip verified: a BIR containing
  `arc.retain` / `arc.release` must parse and print symmetrically.
  BIR verifier must accept both ops without errors.
  Full end-to-end validation deferred to L1b (strings on ARC); B0 itself has no
  Pascalli-level golden tests — its correctness is proven when L1b passes.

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
