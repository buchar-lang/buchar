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

Note: SEP-2 (below) retains LLVM-materialized model but properly organises it.
B1 should be re-evaluated after SEP-2 is complete.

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

#### SEP-1 — Validator Decoupling

**What:** Replace the monolithic opcode allowlists in `validator.cpp` with a
registration API. Each language registers its supplemental opcodes when its
lowering package initialises. The validator accepts the core set ∪ the registered
set for the package's language. No behaviour changes; only ownership of the
allowlist entries moves.

**Bootstrap after context compaction:**
```
Read:    docs/references/architecture/source_of_truth_map.md
         docs/languages/bubas/lowering/lowering_overview.md
Inspect: src/compiler/dyn-lower/validator.cpp (lines 19–94 = allowlists to shrink)
         include/bucle/compiler/dyn-lower/validator.hpp
         languages/bubas/lowering/src/dynamic_lowerer.cpp (registration call site)
```

**Files changed:**
- `include/bucle/compiler/dyn-lower/validator.hpp`
  Add: `void registerLanguageOpcodes(const std::string& lang,
       std::unordered_set<std::string> exprOpcodes,
       std::unordered_set<std::string> stmtOpcodes);`
- `src/compiler/dyn-lower/validator.cpp`
  Implement registration (global registry keyed by lang string).
  Shrink `kExprOpcodes` / `kStmtOpcodes` to generic + PASCALLI-named ops only
  (remove all 24 BUBAS/BASIC entries).
  In `validateLoweringPackage`: merge registered opcodes for the package language
  before the opcode lookup.
- `languages/bubas/lowering/src/dynamic_lowerer.cpp`
  Add call to `registerLanguageOpcodes("bubas", {…expr…}, {…stmt…})` on
  lowering package initialisation.

**New files:** none

**Parity impact:** None. The validator only checks package legality before
compilation begins; neither pipeline path is affected at runtime.

**Validation:**
```
cmake --build out\build\clang-release-win -- -j 1
python tests/harness/python/run_sem.py
```
Also verify BUBAS compile tests still pass.

**Documentation updates at completion:**
- `docs/references/architecture/source_of_truth_map.md`
  Update Lowering opcode behaviour row: validator ownership is now split
  (core set in `validator.cpp`; BUBAS set registered by BUBAS dynamic lowerer).
- `docs/languages/bubas/lowering/lowering_overview.md`
  Add note: BUBAS ops are registered via `registerLanguageOpcodes` at startup.

---

#### SEP-2 — Runtime Segregation

**What:** Move all PASCALLI and BUBAS runtime-definer functions out of
`llvm_runtime.cpp` into language-owned files. `materializeBuiltinRuntime`
becomes a dispatcher that calls language-registered callbacks after completing
the generic CRT + ARC setup. The core runtime shrinks by ~1 170 LOC.

Core runtime retains (unchanged): CRT wrappers (`getOrCreatePrintf` etc.),
generic write/read helpers (`write_i64`, `write_f64`, `write_bool`, `write_char`,
`write_newline`, `read_i64`, `read_f64`, `read_line`), ARC infrastructure
(`defineBucleArc*`, `getBucleArcHeaderStructTy`, `getBucleArcTypeDescStructTy`).

**Bootstrap after context compaction:**
```
Read:    docs/references/architecture/source_of_truth_map.md
Inspect: src/compiler/backend/runtime/llvm_runtime.cpp
           lines 58–1047  → PASCALLI definers + PASCALLI helpers to move
           lines 1049–1621 → BUBAS definers to move
           lines 1622–1635 → materializeBuiltinRuntime() call site to refactor
         include/bucle/compiler/backend/runtime/llvm_runtime.hpp
         CMakeLists.txt lines ~330–336 (bucle_runtime target)
```

**Files changed:**
- `include/bucle/compiler/backend/runtime/llvm_runtime.hpp`
  Add: `void registerLanguageRuntime(const std::string& langKey,
       std::function<void(llvm::Module&)> materializer);`
- `src/compiler/backend/runtime/llvm_runtime.cpp`
  Implement registration (global registry). In `materializeBuiltinRuntime`:
  remove direct PASCALLI and BUBAS definer calls; add iteration over all
  registered callbacks after the ARC setup block. Retain all generic helpers.
  Remove: `getPascalStringStructTy`, `getOrCreatePascalString*`,
  `definePascal*BodyIfNeeded` (×20), `defineWriteCStrBodyIfNeeded`,
  `getBubasStringStructTy`, `getOrCreateBubasString*`,
  `defineBubas*BodyIfNeeded` (×23).
- `CMakeLists.txt`
  Add new `.cpp` sources to PASCALLI and BUBAS lowering targets.

**New files:**
- `languages/pascalli/lowering/src/pascalli_runtime.cpp`
  Contains: all `definePascal*BodyIfNeeded` functions, `getPascalStringStructTy`,
  `getOrCreatePascalStringAlloc/TypeId/Desc`.
  Rename: `defineWriteCStrBodyIfNeeded` → `definePascalWriteStringBodyIfNeeded`
  (name was deceptively generic; body hardcodes PascalString struct layout).
  Register: `registerLanguageRuntime("pascalli", [](llvm::Module& M){ … });`
- `languages/bubas/lowering/src/bubas_runtime.cpp`
  Contains: all `defineBubas*BodyIfNeeded` functions, `getBubasStringStructTy`,
  `getOrCreateBubasString*`.
  Register: `registerLanguageRuntime("bubas", [](llvm::Module& M){ … });`

**Rename call site for `write_cstr`:** any lowering op that emits a call to
`write_cstr` must be updated to use the new name `write_pascal_string`. Check
`src/compiler/lowering/ops/lower_ops.cpp` and `languages/pascalli/lowering/`.

**Parity impact:** None. `materializeBuiltinRuntime` produces identical LLVM IR;
only the internal call chain changes. Both pipeline paths call the same function.

**Validation:**
```
cmake --build out\build\clang-release-win -- -j 1
python tests/harness/python/run_sem.py
bucle compile --emit ll <any pascalli test> (spot-check runtime materialisation)
```

**Documentation updates at completion:**
- `docs/languages/pascalli/runtime/runtime_helpers.md`
  Update file locations: PASCALLI runtime now in
  `languages/pascalli/lowering/src/pascalli_runtime.cpp`.
- `docs/languages/bubas/runtime/runtime_helpers.md`
  Update file locations: BUBAS runtime now in
  `languages/bubas/lowering/src/bubas_runtime.cpp`.
- `docs/references/architecture/source_of_truth_map.md`
  Update LLVM backend row: language runtimes now language-owned; registration
  via `registerLanguageRuntime`; core retains only generic CRT + ARC.

---

#### SEP-3a — Lower Ops: BUBAS Tier C Separation

**What:** Move all 29 BUBAS/BASIC Tier C op implementations out of core
`lower_ops` into a BUBAS-owned library. Introduce a supplemental opcode
dispatcher registration mechanism in the dynamic interpreter so that BUBAS-specific
ops dispatch through the BUBAS context type without polluting the generic path.
Core `lower_ops.hpp/.cpp` shrinks to Tier A ops only (Tier B parameterisation
comes in SEP-3b).

**Bootstrap after context compaction:**
```
Read:    docs/references/architecture/dynamic_vs_hardcoded_modes.md
         docs/languages/bubas/lowering/lowering_overview.md
Inspect: include/bucle/compiler/lowering/ops/lower_ops.hpp
           lines 218–433 = BUBAS/BASIC declarations to remove
         src/compiler/lowering/ops/lower_ops.cpp
           lines ~1900–3100 = BUBAS/BASIC implementations to move
         include/bucle/compiler/dyn-lower/interpreter.hpp (dispatch mechanism)
         src/compiler/dyn-lower/interpreter.cpp (dispatch loop)
         src/gen/emit_lower_package.cpp lines 420–626 (BUBAS emitter branches)
         languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp
         CMakeLists.txt lines ~292–310 (bucle_lower_ops target)
```

**Files changed:**
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`
  Remove: all 29 Tier C declarations (lines 218–433).
- `src/compiler/lowering/ops/lower_ops.cpp`
  Remove: all 29 Tier C implementations.
- `include/bucle/compiler/dyn-lower/interpreter.hpp`
  Add: `void registerLangOpcodeDispatcher(const std::string& lang,
       std::function<bool(const std::string& op,
                          ::bucle::lower::LoweringContext&,
                          const ::bucle::ast::BaseASTNode&,
                          const LoweringInstruction&)> dispatcher);`
- `src/compiler/dyn-lower/interpreter.cpp`
  Implement dispatcher registry. In the dispatch loop: after generic op lookup
  fails, call the registered dispatcher for the package's language; if it
  returns `true`, continue to next instruction.
- `src/gen/emit_lower_package.cpp`
  Extract BUBAS emitter branches (lines 420–626) into a static helper
  `emit_lower_step_body_bubas(os, step)`. In `emit_lower_step_body`: call this
  helper only when `package.language == "bubas"`. Generic and PASCALLI branches
  remain in the main function.
- `languages/bubas/lowering/src/dynamic_lowerer.cpp`
  Call `registerLangOpcodeDispatcher("bubas", dispatcher)` on init.
  Dispatcher: downcasts `LoweringContext&` to `bubas::lowering::Context&`
  (safe: BUBAS dynamic lowerer always constructs `bubas::lowering::Context`),
  then calls the appropriate function from `bubas_lower_ops.hpp`.
  Add contract comment: "BUBAS dynamic lowerer always constructs
  bubas::lowering::Context; dispatcher downcast is safe by construction."

**New files:**
- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bubas_lower_ops.hpp`
  Declares all 29 Tier C functions taking `bubas::lowering::Context&`.
- `languages/bubas/lowering/src/bubas_lower_ops.cpp`
  Implements all 29 Tier C functions (moved from `lower_ops.cpp`).

**CMakeLists changes:**
- `bucle_lower_ops`: no longer compiles BUBAS Tier C (they are removed from
  `lower_ops.cpp`).
- BUBAS lowering CMake target: add `bubas_lower_ops.cpp`; add dependency on
  `bucle::lower_ops` (BUBAS ops still call shared BIR builder helpers).

**Generator update:** the generated BUBAS `lowering_engine.cpp` must
`#include <bucle/langs/bubas/lowering/bubas_lower_ops.hpp>` and construct
`bubas::lowering::Context` (it already does; only the include is new).
Update the generator template for BUBAS engine to emit this include.

**Parity impact:** Both paths still call the same `impl_*` functions; only the
dispatch path changes for the dynamic interpreter. BUBAS JSON contract is
unchanged; no regeneration required. P3 compliance: Tier C ops are *removed*
from core definition sites, not added; all three BUBAS-side sites (SEP-1
registration, SEP-3a dispatcher, SEP-3a emitter helper) are updated together.

**Validation:**
```
cmake --build out\build\clang-release-win -- -j 1
python tests/harness/python/run_sem.py
```
PASCALLI and BUBAS compile tests must both pass.

**Documentation updates at completion:**
- `docs/languages/bubas/lowering/lowering_overview.md`
  Update: Tier C op implementations now in
  `languages/bubas/lowering/src/bubas_lower_ops.cpp`; dispatcher registered
  via `registerLangOpcodeDispatcher`.
- `docs/references/architecture/dynamic_vs_hardcoded_modes.md`
  Add: language-specific op dispatch — supplemental dispatcher registration
  allows language ops to use language-specific context subclasses.
- `docs/references/architecture/source_of_truth_map.md`
  Update Lowering opcode behaviour row: core `lower_ops` now Tier A only;
  BUBAS Tier C in `languages/bubas/lowering/`.

---

#### SEP-3b — Lower Ops: PASCALLI Tier B Parameterisation

**What:** Extend the `writeFns`/`readFns` pattern to every generic op that
currently hardcodes PASCALLI runtime function names. After this phase no
`pascal_*` string appears in core `lower_ops.cpp`. PASCALLI provides all
function names through its `lower.json` contract. The ops remain in
`bucle_lower_ops` and become genuinely reusable by future languages.

**Bootstrap after context compaction:**
```
Read:    docs/languages/pascalli/lowering/lowering_overview.md
Grep:    pascal_   in src/compiler/lowering/ops/lower_ops.cpp
Inspect: languages/pascalli/lowering/pascalli_lower.json (current args shapes)
         src/gen/emit_lower_package.cpp (existing writeFns pattern for reference)
         src/compiler/dyn-lower/interpreter.cpp (existing writeFns reading for reference)
```

**Ops to parameterise and new JSON args fields:**

| Op | Remove hardcoded | Add JSON args field |
|---|---|---|
| `impl_emit_const_cstr` | `pascal_string_from_literal` | `"stringFromLiteralFn": "pascal_string_from_literal"` |
| `impl_emit_binary_op` | `pascal_string_eq`, `pascal_string_concat` | `"stringOpFns": {"eq": "pascal_string_eq", "concat": "pascal_string_concat"}` |
| `impl_emit_unary_op` | `pascal_abs_i64/f64`, `pascal_trunc`, `pascal_round`, `pascal_sqrt`, `pascal_ord_bool`, string length/copy/pos/insert/delete | `"builtinFns": {"Abs": "pascal_abs_i64", "Sqrt": "pascal_sqrt", …}` (extends the existing `inputFns` pattern shape) |
| `impl_lower_set_literal` | `pascal_set_fill_range` | `"setFillRangeFn": "pascal_set_fill_range"` |
| `impl_lower_program` | `pascal_strings_init` | `"runtimeInitFns": ["pascal_strings_init"]` (list: languages may have zero or many) |

**Comment fix (no logic change):** in `ensure_slot` private helper, update the
`TypeKind::String` branch comment from "String slot holds a PascalString* (heap
pointer)" to "String slot holds an ARC-managed heap pointer (i8*); initialised
to null for null-safe copy-on-assign." The actual code (`typePtr(typeI8())`) is
already language-agnostic; only the comment was misleading.

**Files changed:**
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`
  Update signatures of 5 functions (add new parameters).
- `src/compiler/lowering/ops/lower_ops.cpp`
  Replace all `pascal_*` hardcoded string literals with the new parameters;
  update `ensure_slot` comment.
- `src/gen/emit_lower_package.cpp`
  Add reading of new JSON args fields and emitting them as string/map literals
  in the generated calls — same pattern as existing `writeFns` emission.
- `src/compiler/dyn-lower/interpreter.cpp`
  Add reading of new JSON args fields and passing them to op calls at runtime
  — same pattern as existing `writeFns` reading.
- `languages/pascalli/lowering/pascalli_lower.json`
  Add new args fields to all affected node hooks.

**Regenerate and submit after JSON update:**
```
bucle gen --language pascalli --lower on
bucle submit --language pascalli --what lowering
```

**Parity impact:** Both paths now read function names from the JSON contract.
The same values are compiled in (hardcoded path) and read at runtime (dynamic
path). Identical LLVM IR guaranteed. P3 compliance: all three PASCALLI-side
definition sites (JSON, generator, interpreter) updated simultaneously.

**Validation:**
```
cmake --build out\build\clang-release-win -- -j 1
python tests/harness/python/run_sem.py
bucle compile --emit ll <any pascalli test>  (spot-check LL output unchanged)
```
BUBAS tests must also still pass (BUBAS does not use these ops via the generic path).

**Documentation updates at completion:**
- `docs/languages/pascalli/lowering/lowering_overview.md`
  Document new JSON args fields for Tier B ops; link to the `writeFns` pattern.
- `docs/references/architecture/source_of_truth_map.md`
  Confirm lowering ops ownership is now clean: core ops are language-agnostic;
  all language-specific function names live in language JSON contracts.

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
