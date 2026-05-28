# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Planned

---

### BUBAS — ZX Spectrum-flavoured Tiny BASIC

BUBAS-1 through BIR-8 complete — see `done.md`.

---

### Semantic generation

- Implement semantic dump / inspection tools for `bucle::sem`; expose in CLI commands.

---

### Pascalli language completeness

#### L8 — Nested procedures and static links (optional, last)

Hardest phase; conflicts with the performance goal due to added indirection.
Implement only if real use cases require it.

- Nested procedure declarations inside a procedure body.
- Static link (parent frame pointer) passed as hidden first argument.
- Access to enclosing scope variables through the static link.
- Changes calling convention; requires the scope chain to carry frame addresses.

---

### BUCLE infrastructure phases

#### B1 — Runtime ownership decision

Decide whether the BUCLE/PASCALLI runtime stays LLVM-materialized (current model,
implemented via `llvm_runtime.cpp`) or is externalized as a separately compiled
and linked library. Decision must account for PASCALLI distribution and the
longer-term BUCHAR deployment model.

Note: SEP-2 is complete — runtime is now organised with language runtimes
registered via `registerLanguageRuntime`. B1 can now be evaluated with that
clean foundation.

---

### SEP — Core / Language Separation

**Goal:** Remove all language-specific code from BUCLE core infrastructure so that
the lowering layer is genuinely reusable. Apply the `writeFns`/`readFns`
parameterisation pattern consistently. Establish the language author contract
(rules LA1–LA6 in CLAUDE.md / AGENTS.md) that prevents recurrence.

**Audit summary (conducted 2026-05-26):**

Six contamination sites were identified, all in the lowering layer. Everything
upstream (frontend, AST, BIR, semantics) is clean.

| Site | BUBAS | PASCALLI |
|---|---|---|
| `LoweringContext` fields | 12 BUBAS-specific fields promoted into core struct | none |
| `lower_ops.hpp/.cpp` | 29 explicit `impl_lower_bubas_*` / BASIC declarations | 5+ generic-named ops hardcode `pascal_*` fn names |
| `validator.cpp` | 24 BUBAS/BASIC opcodes in core allowlist | none (PASCALLI ops have generic names) |
| `emit_lower_package.cpp` | 29 BUBAS emitter branches baked into core generator | none (PASCALLI emitters are in generic branches) |
| `llvm_runtime.cpp` | 23 `defineBubas*` functions (~570 LOC) | 20 `definePascal*` functions (~600 LOC) |

**Design decisions (already made):**

- **Tier B parameterisation uses the JSON contract**, not C++ callbacks.
  Function names required by parameterised ops are specified in each language's
  `lower.json` (same mechanism as existing `writeFns`/`readFns`). The generator
  reads them at build time; the dynamic interpreter reads them at runtime.
- **BASIC-family ops (state-machine, f64-typed) are owned by BUBAS exclusively.**
  If BUCHAR proves to need a BASIC-style execution model, the ops can be promoted
  to a shared `basic_lower_ops` library at that time. No premature abstraction now.
- **`ensure_slot` String branch is already generic.** The code creates an `i8*`
  (opaque ARC heap pointer), which is correct for any ARC-managed string type.
  Only the comment ("PascalString*") needs updating — no logic change required.

**Op tier classification:**

- **Tier A (truly generic — keep as-is in `bucle_lower_ops`):**
  `lower_if`, `lower_while`, `lower_repeat`, `lower_for`, `lower_loop_ctrl`,
  `lower_sequence_stmts`, `lower_assign`, `emit_goto`, `lower_label_entry`,
  `lower_routine_decl`, `lower_deref`, `lower_address_of`, `lower_nil`,
  `lower_new_stmt`, `lower_dispose_stmt`, `emit_const_i1`, `emit_number_const`,
  `lower_case`, `lower_array_access`, `lower_field_access`, `lower_unit`,
  `alloca_decl_idents`, `lower_program`, `lower_call_stmt`, `load_symbol_value`,
  `emit_call`, `emit_unary_op`, `emit_binary_op`
  *(the last six become Tier A after SEP-3b removes their hardcoded PASCALLI names)*

- **Tier B (parameterised generic — parameterise via JSON, stay in `bucle_lower_ops`):**
  `emit_const_cstr`, `emit_unary_op`, `emit_binary_op`, `lower_set_literal`,
  `lower_program` *(post-SEP-3b)*

- **Tier C (language-specific — move to language library):**
  BUBAS: `lower_sm_for/next/program/goto/gosub/return`, `lower_basic_if/stop/print/program`,
  `emit_raw_cstr`, `emit_f64_const/unary/binary`, `load_f64_var`, `lower_f64_assign`,
  `lower_bubas_dim/array_access/string_literal/identifier/assign/binary_op/
  string_unary_fn/string_arg_numeric_fn/def_fn/fn_call/input/numeric_unary_fn/rnd`

---

#### SEP-3c — LoweringContext Cleanup

**What:** Remove the 12 BUBAS-specific fields that were promoted into
`LoweringContext` and restore them to `bubas::lowering::Context`. After this
phase `LoweringContext` is fully generic: no language-specific fields, no
BUBAS-shaped state. This phase depends on SEP-3a (BUBAS ops already moved to
BUBAS library and already take `bubas::lowering::Context&`).

**Bootstrap after context compaction:**
```
Inspect: include/bucle/compiler/lowering/context.hpp
           lines 70–108 = 12 fields to remove
         languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp
           = destination for those 12 fields
         languages/bubas/lowering/src/dynamic_lowerer.cpp
           (dispatcher contract comment added in SEP-3a)
```

**Fields to move** (from `LoweringContext` to `bubas::lowering::Context`):
`namedSlots`, `arraySlots`, `arrayDims`, `strSlots`, `isStr`, `forLoops`,
`allocaBlock`, `pcSlot`, `gosubStk`, `gosubSp`, `smDispatch`, `smNextLine`

**Files changed:**
- `include/bucle/compiler/lowering/context.hpp`
  Remove the 12 fields and their comments (lines 70–108).
  Update struct comment to note it is now fully generic.
- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp`
  Add the 12 fields with their comments.
  Update the class comment ("isStr and strSlots are inherited from
  LoweringContext (promoted in BIR-6)") to "BUBAS-specific execution state:
  named slots, string slots, state-machine registers."

**No changes needed to `bubas_lower_ops.cpp`** — it already takes
`bubas::lowering::Context&` (established in SEP-3a); the fields are just
found there now rather than in the base class.

**No changes needed to `languages/bubas/lowering/src/context.cpp`** unless it
has explicit field initialisers for the moved fields (check and update if so).

**Parity impact:** None. Fields are unchanged; only their home struct changes.
BIR output is identical. Build will catch any remaining access from generic code.

**Validation:**
```
cmake --build out\build\clang-release-win -- -j 1
python tests/harness/python/run_sem.py
```
A clean build is the primary correctness signal — any residual access of moved
fields from generic code is a compile error.

**Documentation updates at completion:**
- `include/bucle/compiler/lowering/context.hpp` header comment
  Add note: `LoweringContext` is now fully language-agnostic; language-specific
  execution state lives in language-owned context subclasses.
- `docs/references/architecture/source_of_truth_map.md`
  Final update: confirm lowering context row reflects clean generic struct.
- Any doc that previously mentioned "BUBAS-promoted fields in LoweringContext"
  (search for `namedSlots`, `strSlots`, `smDispatch` in `docs/`) — update to
  reflect new location.

---

### BUCHAR preparation

- ARC framework (B0) is the primary shared infrastructure step toward BUCHAR.
  BUCHAR object types will register with `bucle_arc_register_type` the same way
  Pascalli strings do in L1b.
- The SEP refactoring (above) directly addresses the open item "Identify which
  Pascalli semantic/lowering helpers are genuinely language-agnostic." Answer:
  Tier A ops are immediately reusable; Tier B ops become reusable after SEP-3b.
  BUCHAR will use both without modification, providing only its own function
  names in `buchar_lower.json`.
- Design a clearer long-term runtime ABI naming and ownership strategy (see B1).

---

## Notes

- PASCALLI remains the active proving ground; work done here should prepare
  reusable infrastructure for BUCHAR.
- Final fixes must remain in canonical sources, not only in generated outputs.
- The `run_sem.py` harness is the gating validation path for any lowering change.
- Correct build command: `cmake --build out\build\clang-release-win -- -j 1`
- Correct sem harness: `python tests/harness/python/run_sem.py`
- Correct test cases root: `tests/pascalli/sem/`
- Open question: `src/cli/` eventual home — stays at `src/cli/` for now; revisit
  if a second tool is added.
