# BUCLE / BUCHAR / PASCALLI — To-Do

Active tracking of planned and ongoing engineering work.
Completed items live in `done.md`. Long-term vision lives in `visions.md`.

---

## Ongoing

### Array type in Pascalli — infrastructure complete (F-4 done)

Purpose: validate the completed infrastructure. Adding `array[low..high] of T`
must require only `.bgsyn` + three JSON contract files — no handwritten C++.

---

## Planned

---

### Gen emitter refactor — shared opcode impls + template infrastructure (T-series, T-1 through T-3 done)

**Goal**: Eliminate the dual-maintenance risk between the dynamic lowering interpreter and
the hardcoded/transpiled code generator by extracting opcode logic into shared `impl_*`
functions. Introduce `.tpl` file templates for large boilerplate blocks, embedded at compile
time via Python + CMake. Result: adding or correcting an opcode requires touching one place;
both execution modes are guaranteed to run identical logic.

**Resolved decisions:**
- New shared sublayer as a separate CMake target (`src/compiler/lowering/ops/`,
  `src/compiler/sem/ops/`) — both interpreter and generated hardcoded code depend on it (1a)
- `.tpl` files embedded at compile time via `embed_templates.py` + CMake `add_custom_command` (2b)
- Substitution delimiter: `{{key}}`
- Large boilerplate blocks (50+ lines of real C++) → `.tpl` files
- Small structural scaffolding (~5–10 lines) → inline `constexpr const char*`

---

#### T-1 — Lowering ops sublayer + shared impl functions

**Scope:** `emit_lower_package.cpp` (22 opcodes in `emit_lower_step_body`), the dyn-lower
interpreter, CMakeLists.txt.

**Decision gate at T-1 start:** `LoweringContext` currently lives in `src/compiler/dyn-lower/`.
The new sublayer `src/compiler/lowering/ops/` must use it without pulling in the full
interpreter. Before writing any code, determine whether `LoweringContext` moves to
`src/compiler/lowering/` (cleaner layer boundary, requires include path migration) or whether
the sublayer is placed inside `dyn-lower/` as a distinct CMake component (no migration, but
blurs the dyn-lower boundary). Present options and wait for explicit approval.

Steps:
1. Resolve and record the `LoweringContext` placement decision.
2. Create the new CMake target; wire into CMakeLists.txt so both `bucle_lower` (interpreter)
   and the generated hardcoded language targets depend on it.
3. Implement all 22 `impl_lower_*` functions. Each takes `LoweringContext&`,
   `const ast::BaseASTNode&`, and all opcode-specific field names as explicit `std::string`
   parameters — no JSON at this level. The function body is exactly what `emit_lower_step_body()`
   currently builds as text for that opcode.
4. Refactor the `dyn-lower/` interpreter: each opcode case extracts field names from JSON args
   at runtime, then calls the corresponding `impl_lower_*` function.
5. Refactor `emit_lower_package.cpp`'s `emit_lower_step_body()`: each opcode case emits a
   single-line call to the corresponding `impl_lower_*` function with field names baked in as
   string literals. The ~700-line string-building body collapses to ~25 one-liner cases.

**Validation:** release build clean; `run_sem.py` → OK; `pascalli compile` smoke test on a
golden case.
*(Optional commit: `T-1: lowering ops sublayer + shared impl_lower_* functions`)*

---

#### T-2 — Template infrastructure + lowering emitter boilerplate extraction

**Scope:** `src/gen/`, CMakeLists.txt, `emit_lower_package.cpp`.

Steps:
1. Create `src/gen/templates/lower/` and `src/gen/templates/sem/` directories.
2. Write `src/gen/embed_templates.py`: scans `src/gen/templates/`, converts each `.tpl` file
   to a `constexpr const char*` constant named after the file path, writes a single
   `embedded_templates.hpp` to the CMake binary output directory.
3. Add `find_package(Python3 REQUIRED COMPONENTS Interpreter)` and the `add_custom_command`
   to CMakeLists.txt. Wire the generated header as a dependency of `bucle_cppgen`.
4. Extract large fixed blocks from `emit_lower_package.cpp` to `.tpl` files:
   - `lower/engine_static_helpers.tpl` — the ~15 static utility functions
     (`collect_post_order`, `collect_sequence_items`, `child_field`, `block_has_terminator`,
     `resolved_type`, `resolved_symbol`, `slot_for`, `bir_type`, `ensure_slot`, `canon_op`,
     `label_block`, `ensure_fn`, `is_forward_or_external`, `lower_subroutine_body`,
     `node_type_matches`)
   - `lower/engine_class_frame.tpl` — `GeneratedLowerer` class skeleton (constructor,
     destructor, `lowerExprTree`, `lowerStatement` — the invariant structural parts)
5. Add inline `constexpr const char*` constants for small structural scaffolding (package
   header template, engine header template — ~5–10 lines each).
6. Update `emit_lower_package.cpp` to load from embedded templates instead of building these
   blocks as string literals.

**Validation:** release build clean; confirm generated `lowering_engine.cpp` is functionally
identical to pre-T-2 output; `run_sem.py` → OK.
*(Optional commit: `T-2: template infrastructure + lowering emitter boilerplate extraction`)*

---

#### T-3 — Semantic pass ops sublayer + shared impl functions

**Scope:** `emit_sem_passes.cpp` (23 opcodes in `emit_step_body`), the sem pass interpreter,
`src/gen/templates/sem/`.

**Decision gate at T-3 start:** Semantic pass opcodes interact more tightly with surrounding
scaffolding than lowering opcodes do — they reference `sem::Context`, `SemanticPackage`
(`pkg`), and helper lambdas. Some complex opcodes (`build_routine_type`,
`declare_symbols_from_sequence`) have long argument lists. Before writing code, determine the
`impl_sem_*` function signature strategy: flat argument list vs. a small shared context struct.
Present options and wait for explicit approval.

Steps:
1. Resolve and record the sem impl function signature strategy.
2. Create `src/compiler/sem/ops/` CMake target; wire dependencies.
3. Implement all 23 `impl_sem_*` functions under the agreed signature strategy.
4. Refactor the sem interpreter to call the shared functions.
5. Refactor `emit_sem_passes.cpp`'s `emit_step_body()` to generate single-line calls.
6. Extract large fixed blocks to `.tpl` files:
   - `sem/pass_helpers.tpl` — static helper functions (`nmatch`, `cfield`, `own_scope`,
     `seq_items`, `extract_ident`, `extract_str`, `ident_role_eq`, `collect_children`,
     `resolved_type`)
   - `sem/pass_class_frame.tpl` — `ASTPass` class skeleton and walk/process function frames

**Validation:** release build clean; `run_sem.py` → OK.
*(Optional commit: `T-3: sem ops sublayer + shared impl_sem_* functions + sem template extraction`)*

---

#### T-4 — Opcode registration table

**Scope:** new registration header in `src/compiler/lowering/ops/` and `src/compiler/sem/ops/`.

Steps:
1. Define a C++ opcode table — a map from opcode name string to `OpcodeEntry` (holds name,
   required arg keys, a no-op validator callable). One table each for lowering and sem opcodes.
2. Both the interpreter and the generator validate opcode names against the table at startup
   in debug builds. An unknown opcode name in JSON produces a clear diagnostic; the table
   becomes the canonical list of supported opcodes for both modes.
3. Update `docs/concepts/` if an opcode reference document exists there.

**Validation:** inject an intentionally unknown opcode name in a test JSON; confirm diagnostic
is emitted; `run_sem.py` → OK with no regressions.
*(Optional commit: `T-4: opcode registration table`)*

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
