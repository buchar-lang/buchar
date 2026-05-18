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

#### L9b — Unit imports, Stage 2: `unit`/`interface`/`implementation`/`initialization`/`finalization` *(L9b-1 through L9b-7 complete — see `done.md`)*

##### L9b-8 — Multi-file exe: auto-compile and link unit files *(complete — see `done.md`)*

##### L9b-9 — Dynamic/hardcoded parity for unit imports *(complete — see `done.md`)*

**Goal:** `bucle compile --language pascalli --mode dynamic` must produce artifacts
identical to `--mode hardcoded` (and `pascalli compile`) for programs that use units.

**Three gaps to close:**

1. **`src/compiler/sem/execution.cpp`** — `run_dynamic_pipeline`: add a pre-pass bridge
   that runs `resolve-uses` (hardcoded C++ pass) before `interpretSemanticPackage`.
   Transfer unit metadata (`unitScopes`, `unitFilePaths`, `unitInitNames`,
   `unitFinalNames`, `unitInitSet`, `unitFinalSet`, owned scopes/symbols) into
   `result.sem` so the JSON passes see resolved unit symbols via `bindIdentifier`.

2. **`src/cli/cmd/compile_engine.cpp`** — add the EXE multi-file block to the dynamic
   path (currently hardcoded-only). Dynamic mode needs the same: compile main→obj,
   compile units→obj (using the dynamic parser), link all with `linkObjects`.

3. **`src/compiler/dyn-lower/validator.cpp`** + **`interpreter.cpp`** + **`pascalli_lower.json`**:
   register `lower_unit` op and add `UnitDeclarationASTNode` entry so unit files compile
   identically in both modes.

4. **Remove `harness.hardcoded-only` markers** from `uses_basic` and `uses_transitive`;
   re-capture goldens; `run_sem.py` must pass with full dynamic==hardcoded check.

**Goal:** `pascalli compile --emit exe main.pas` automatically compiles all unit files
referenced in the `uses` clause to `.obj`, then links them together with `main.obj` to
produce the final executable. `--emit ll` and `--emit bir` are unchanged (single-file,
external declarations only).

**Architecture decisions (locked):** D1=A (auto-detect from uses), D2=A1 (CLI layer),
D3=Option 1 (new `sem::Context` field), D4=X (exe only).

**Files to change:**

1. `include/bucle/compiler/sem/context.hpp` — add after `unitFilePaths`:
   ```cpp
   // Absolute paths of resolved unit files, DFS order (parallel to unitInitNames).
   // Populated by ModuleResolutionPass; read by compile_engine for --emit exe.
   std::vector<std::string> unitFilePaths;
   ```

2. `languages/pascalli/sem/src/module_resolution_pass.cpp` — in `resolve_unit`, alongside
   `sem.unitInitNames.push_back(name)`:
   ```cpp
   sem.unitFilePaths.push_back(file.string());
   ```

3. `include/bucle/compiler/backend/llvm/pipeline.hpp` — add:
   ```cpp
   // Link multiple object files into a single executable.
   bool linkObjects(const std::vector<std::string>& objPaths,
                    const std::string& exePath);
   ```
   Add `#include <vector>`.

4. `src/compiler/backend/llvm/pipeline.cpp` — add `linkObjects` (multi-obj generalisation
   of `linkEXE_Windows`); update the `EmitKind::EXE` case to call
   `linkObjects({obj}, exe)` instead of `linkEXE_Windows(obj, exe)`.

5. `src/cli/cmd/compile_engine.cpp`:
   - `run_pipeline_on_ast`: add `std::vector<std::string>* outUnitFilePaths = nullptr`;
     after `runSemanticPipeline` succeeds, populate it from `semResult.sem.unitFilePaths`.
   - `run_compile` hardcoded path: when `opt.emit == EmitKind::EXE`, replace the current
     single-file loop with:
     1. Compile main file with overridden `emit=OBJ` → `main.obj`, capture `unitFilePaths`.
     2. For each unit path: parse and compile with `emit=OBJ` → `unit.obj`.
     3. Collect all `.obj` paths; call `bucle::llvmutil::linkObjects(allObjs, exePath)`.

**Validate:**
```bash
pascalli compile --output-dir out/ir --emit exe tests/pascalli/sem/uses_basic/main.pas
# Must produce out/ir/main.exe; running it must print:
#   mylib init
#   hello from mylib
#   ok
#   mylib final
```
`run_sem.py` must still pass.

**Architecture decisions locked in:**

* D1=A: Hard switch — `unit` keyword required; `<start>` gains a second alternative.
* D2=B: Simplified two-section — `interface` (headers only), `implementation` (bodies),
  `initialization` (optional), `finalization` (optional, program-epilogue mechanism).
* D3=A: `ModuleResolutionPass` extracts from `interface` section only.
* D5=A: `Context.unitInitNames` / `Context.unitFinalNames` populated by the pass;
  `impl_lower_program` emits calls in preamble (init) and before `ret i32 0` (final, reverse).
* D6=A: Finalization via program epilogue, reverse of init order.
* D7=B: `bir::Module` gains `isUnit` flag and `exportedFunctions` set;
  `bir_to_llvm.cpp` assigns `InternalLinkage` to non-exported functions in unit modules.

**Context to collect before starting any phase (if session is cold):**

* `languages/pascalli/grammar/modules/pascalli_declarations.bgsyn` — grammar patterns; the
  `<uses_clause>` and `<program_sequence>` rules show the SequenceItemASTNode linked-list idiom
  and how optional `[...]` blocks work.
* `languages/pascalli/grammar/pascalli.bgsyn` — the `<start>` rule (currently one alternative).
* `languages/pascalli/ast/pascalli_ast.json` — AST node schema; the `pascalli_declarations`
  group is where new nodes go.
* `languages/pascalli/sem/src/module_resolution_pass.cpp` — `node_is()`, `get_child()`,
  `inject_symbol()`, `extract_decls()`, `resolve_unit()` — all must be adapted for L9b-4.
* `src/compiler/lowering/ops/lower_ops.cpp` — `impl_lower_program()` is the model for
  `impl_lower_unit()`; `ensure_fn()` is used to declare external init/final functions.
* `languages/pascalli/lowering/src/lowering_engine.cpp` — `exec_ProgramDeclarationASTNode`
  dispatches to `impl_lower_program`; the same pattern must be followed for `UnitDeclarationASTNode`.
* `include/bucle/compiler/bir/module.hpp` — current `bir::Module` struct (minimal: name,
  types, funcs); D7=B adds `isUnit` and `exportedFunctions`.
* `src/compiler/lowering/bir_to_llvm.cpp` — step 1 loop (`for (auto& F : BM.funcs)`) creates
  all LLVM functions with `ExternalLinkage`; D7=B modifies this to use `InternalLinkage` for
  non-exported functions when `BM.isUnit == true`.
* `include/bucle/compiler/sem/context.hpp` — current `Context` struct; `unitInitNames` and
  `unitFinalNames` (`std::vector<std::string>`) are added in L9b-3.
* `languages/pascalli/cmake/pascalli_init.cmake` — where new `.cpp` sources must be added to
  `_PASCALLI_SEM_SRCS`; no new sem source is needed but check if lowering sources are listed.

---

##### L9b-1 — Grammar + AST: `unit`/`interface`/`implementation`/`initialization`/`finalization`

**Goal:** Parser produces `UnitDeclarationASTNode` for unit files. `<start>` accepts both
`program` and `unit` file forms. `interface` section produces headers-only declarations.
`implementation` section produces full declarations with bodies. `initialization` and
`finalization` sections are optional compound statements.

**Files to change — canonical sources:**

1. `languages/pascalli/ast/pascalli_ast.json` — add to `pascalli_declarations` group:

   ```json
   { "name": "UnitDeclarationASTNode",
     "fields": [
       { "name": "NAME",           "kind": "child" },
       { "name": "USES",           "kind": "child" },
       { "name": "INTERFACE",      "kind": "child" },
       { "name": "IMPLEMENTATION", "kind": "child" },
       { "name": "INITIALIZATION", "kind": "child" },
       { "name": "FINALIZATION",   "kind": "child" }
     ]
   },
   { "name": "InterfaceSectionASTNode",
     "fields": [ { "name": "DECLARATIONS", "kind": "child" } ]
   },
   { "name": "ImplementationSectionASTNode",
     "fields": [ { "name": "DECLARATIONS", "kind": "child" } ]
   }
   ```

   `INITIALIZATION` and `FINALIZATION` children are `CompoundStatementASTNode` (reuse).

2. `languages/pascalli/grammar/modules/pascalli_declarations.bgsyn` — add rules:

   **`<unit_declaration>`** — mirrors `<program_declaration>` but with `'unit'` keyword:
   ```
   <unit_declaration> =
       'unit' : { PUSHTOKEN; }
       <identifier> ';' : {
           CREATE RA UnitDeclarationASTNode;
           POPTOKENA;
           POP RB; SETB role 'unit_name';
           SETNODEA NAME RB;
           PUSH RA;
       }
       ;
   ```

   **`<interface_proc_header>`** — procedure header without body (ends at `;`); produces
   `ProcedureDeclarationASTNode` with null IMPLEMENTATION. Reuse `<procedure_declaration>`
   grammar structure up to the first `;` after the parameter list. Pattern to follow:
   ```
   <interface_proc_header> =
       'procedure' : { PUSHTOKEN; }
       <identifier> <procedure_param_list> : {
           CREATE RA ProcedureDeclarationASTNode;
           POPTOKENA;
           POP RB;   (* params *)
           POP RC;   (* name ident *)
           SETC role 'procedure_name';
           SETNODEA PARAMETERS RB;
           SETNODEA IDENT RC;
           PUSH RA;
       }
       ;
   ```
   Analogously **`<interface_func_header>`** — produces `FunctionDeclarationASTNode` with
   null IMPLEMENTATION; must parse the return type (reuse `<type_specification>`).

   **`<interface_declaration>`** — same shape as `<declaration>` but uses header rules:
   ```
   <interface_declaration> =
       <label_declaration> , <const_declaration> , <type_alias_declaration> ,
       <var_declaration> , <interface_proc_header> , <interface_func_header>
       ;
   ```

   **`<interface_section>`** — keyword `'interface'` followed by zero-or-more declarations,
   producing `InterfaceSectionASTNode` using the same linked-list pattern as `<program_body>`:
   ```
   <interface_section> =
       'interface'
       [ <interface_declaration> : {
           POP RA; CREATE RB SequenceItemASTNode; SETNODEB ITEM RA; PUSH RB; DUP
         }
         [ <interface_declaration> : {
             POP RA; POP RB; CREATE RC SequenceItemASTNode;
             SETNODEC ITEM RA; SETNODEB NEXT RC; PUSH RC
           } ]
         : {
             POP RA; POP RB;        (* drop tail, keep head *)
             CREATE RC InterfaceSectionASTNode;
             SETNODEC DECLARATIONS RB;
             POP RD; SETNODEC USES_NODE...  (* attach pending USES from unit_declaration *)
             PUSH RC;
           }
       ]
       ;
   ```
   Note: The stack at the start of `<interface_section>` has `[unit]` from
   `<unit_declaration>`. After building the interface node, attach it:
   `SETNODEB INTERFACE RA; PUSH RB;` — same as how `<program_sequence>` attaches `USES`.
   The optional-with-empty-section case (no declarations in interface) needs careful
   stack handling — create an empty `InterfaceSectionASTNode` with null DECLARATIONS.

   **`<implementation_section>`** — keyword `'implementation'` followed by zero-or-more
   full declarations (reuse existing `<declaration>` rule), producing
   `ImplementationSectionASTNode` with DECLARATIONS chain. Same linked-list pattern.

   **`<initialization_section>`** — optional block:
   ```
   <initialization_section> = 'initialization' <compound_statement> ;
   ```
   Produces a `CompoundStatementASTNode` (reuse existing node).

   **`<finalization_section>`** — same shape:
   ```
   <finalization_section> = 'finalization' <compound_statement> ;
   ```

   **`<unit_sequence>`** — the top-level orchestrator:
   ```
   <unit_sequence> =
       <unit_declaration> : { LOG <unitsequence> BEGIN; LOGINDENT UP; }
       [ <uses_clause> : {
           POP RA; POP RB; SETNODEB USES RA; PUSH RB;
         } ]
       <interface_section>
       <implementation_section>
       [ <initialization_section> : {
           POP RA; POP RB; SETNODEB INITIALIZATION RA; PUSH RB;
         } ]
       [ <finalization_section> : {
           POP RA; POP RB; SETNODEB FINALIZATION RA; PUSH RB;
         } ]
       : { LOGINDENT DOWN; LOG <unitsequence> END; }
       ;
   ```

3. `languages/pascalli/grammar/pascalli.bgsyn` — change `<start>` to:
   ```
   <start> =
       <program_sequence> '.'
       ,
       <unit_sequence> '.'
       ;
   ```

4. Add `'unit'`, `'interface'`, `'implementation'`, `'initialization'`, `'finalization'`
   as keywords. These are automatically picked up by `bucle gen` from the grammar literals;
   they will appear in the generated `pascalli_tokens.hpp` as `TK_UNIT`, `TK_INTERFACE`, etc.

**Regenerate and submit:**
```bash
bucle gen --language pascalli
bucle submit --language pascalli --what ast
bucle submit --language pascalli --what lexer
bucle submit --language pascalli --what parser
cmake --build out\build\clang-release-win -- -j 1
```

**Validate:** `pascalli parse` on a unit file with `unit mylib; interface procedure Greet;
implementation procedure Greet; begin writeln('hi') end; end.` — AST must show
`UnitDeclarationASTNode` with INTERFACE and IMPLEMENTATION children.
`pascalli parse` on existing `.pas` program files — must still parse unchanged.
`python tests/harness/python/run_sem.py` — must still pass.

---

##### L9b-2 — `bir::Module` visibility metadata *(complete — see `done.md`)*

**Goal:** `bir::Module` tracks whether the module is a unit and which function names are
exported (interface-visible). `bir_to_llvm.cpp` assigns `InternalLinkage` to non-exported
functions in unit modules.

**Files to change:**

1. `include/bucle/compiler/bir/module.hpp` — add two fields:
   ```cpp
   struct Module {
     std::string name = "bucle-module";
     bool isUnit = false;
     std::unordered_set<std::string> exportedFunctions;
     std::vector<Type*> types;
     std::deque<Function> funcs;
   };
   ```
   Add `#include <unordered_set>` and `#include <string>` (already present).

2. `src/compiler/lowering/bir_to_llvm.cpp` — in step 1 (the loop creating LLVM functions),
   after creating `LF`, change linkage for non-exported functions when compiling a unit:
   ```cpp
   const bool isExported = !BM.isUnit ||
       BM.exportedFunctions.count(F.name) ||
       F.name == "main";          // safety: never hide main
   auto linkage = isExported
       ? llvm::Function::ExternalLinkage
       : llvm::Function::InternalLinkage;
   auto *LF = llvm::Function::Create(FTy, linkage,
       F.name.empty() ? "fn" : F.name, &M);
   ```

**Validate:** Build only at this stage. No behavior change until L9b-5 sets `isUnit=true`.

---

##### L9b-3 — BUCLE semantic model: `Context.unitInitNames` / `Context.unitFinalNames` *(complete — see `done.md`)*

**Goal:** Extend `Context` with the two vectors the lowering pipeline reads to emit init/final
calls. No behavior change until L9b-4 populates them.

**Files to change:**

1. `include/bucle/compiler/sem/context.hpp` — add after `unitScopes`:
   ```cpp
   // Unit init names in DFS resolution order (same order as unitScopes).
   // Populated by ModuleResolutionPass; read by impl_lower_program to emit preamble calls.
   std::vector<std::string> unitInitNames;
   // Same unit names in reverse order for finalization epilogue.
   std::vector<std::string> unitFinalNames;
   ```

**Validate:** Build only. `run_sem.py` must still pass.

---

##### L9b-4 — `ModuleResolutionPass`: interface-only extraction + unit name tracking *(complete — see `done.md`)*

**Goal:** The pass adapts to handle both `UnitDeclarationASTNode` (new) and
`ProgramDeclarationASTNode` (Stage 1 compatibility) as unit file roots. Only the
`interface` section's `DECLARATIONS` are injected into the unit scope. After resolving
a unit, push its name to `sem.unitInitNames` (and prepend to `sem.unitFinalNames`).

**Files to change:**

1. `languages/pascalli/sem/src/module_resolution_pass.cpp` — refactor `resolve_unit`:

   After parsing the unit file (`unitRoot`), branch on root type:
   ```cpp
   const ::bucle::ast::BaseASTNode* declHead = nullptr;
   bool isUnitFile = node_is(*unitRoot, "UnitDeclarationASTNode");

   if (isUnitFile) {
     // Recurse: unit's own USES clause lives in the USES field of UnitDeclarationASTNode
     const auto* subUses = get_child(*unitRoot, "USES");
     if (subUses) { /* existing recursion */ }

     // Extract from interface section only
     const auto* iface = get_child(*unitRoot, "INTERFACE");
     if (iface) declHead = get_child(*iface, "DECLARATIONS");
   } else {
     // Stage 1 program-as-unit (backward compat)
     const auto* subUses = get_child(*unitRoot, "USES");
     if (subUses) { /* existing recursion */ }
     declHead = get_child(*unitRoot, "DECLARATIONS");
   }

   ::bucle::sem::Scope* us = sem.createScope(::bucle::sem::ScopeKind::Unit, nullptr);
   extract_decls_from_seq(declHead, us, sem);   // rename existing extract_decls
   sem.unitScopes.push_back(us);

   // Track init/final ordering (DFS: units are already in dependency order)
   sem.unitInitNames.push_back(name);
   sem.unitFinalNames.insert(sem.unitFinalNames.begin(), name);  // reverse
   ```

   Rename `extract_decls(unitRoot, us, sem)` → `extract_decls_from_seq(declHead, us, sem)`
   (takes the DECLARATIONS head pointer directly instead of the root node).

**Validate:** Build. Existing `_uses_basic` and `_uses_transitive` test fixtures still
resolve correctly in hardcoded mode. If unit fixture files are updated to use `unit` keyword
(L9b-1 must be done first), re-test. `run_sem.py` must still pass.

---

##### L9b-5 — Lowering: unit file compilation *(complete — see `done.md`)*

**Goal:** `pascalli compile mylib.pas` on a unit file (rooted at `UnitDeclarationASTNode`)
emits no `main()`, emits all `implementation` procedure/function bodies, emits
`{unitname}_init()` if `INITIALIZATION` is present, emits `{unitname}_final()` if
`FINALIZATION` is present, and populates `BIR.isUnit` + `BIR.exportedFunctions`.

**Files to change:**

1. `src/compiler/lowering/ops/lower_ops.cpp` — add `impl_lower_unit`:
   ```cpp
   void impl_lower_unit(LoweringContext& C,
                         const ::bucle::ast::BaseASTNode& node,
                         const std::string& nameField,
                         const std::string& implField,
                         const std::string& initField,
                         const std::string& finalField);
   ```
   Implementation:
   - Mark the module: `C.M.isUnit = true;`
   - Read unit name: `node.getField(nameField, identNode); identNode->getFieldStr("identifier", unitName);`
   - Walk `implField` (IMPLEMENTATION.DECLARATIONS) via `lowerStmtCallback` — same pattern
     as `impl_lower_program`'s DECLARATIONS walk.
   - Populate `C.M.exportedFunctions` by iterating `C.S->unitScopes` (the last pushed scope
     is this unit's) and inserting each symbol name after canonicalization.
   - If `initField` (INITIALIZATION) child exists: create a BIR function named `unitName + "_init"`,
     create entry block, call `pascal_strings_init()` (use `ensure_fn`), lower the
     initialization compound statement body via `lowerStmtCallback`, emit `ret void`.
   - If `finalField` (FINALIZATION) child exists: same pattern but function named
     `unitName + "_final"`, no `pascal_strings_init` call inside.

   Reference: `impl_lower_program` in the same file as the structural model. The init/final
   function creation pattern mirrors `impl_lower_routine_decl` for the BIR function setup.

2. `languages/pascalli/lowering/src/lowering_engine.cpp` — in `GeneratedLowerer::dispatchStmt`,
   add alongside `exec_ProgramDeclarationASTNode`:
   ```cpp
   if (node_type_matches(node, "UnitDeclarationASTNode")) {
       exec_UnitDeclarationASTNode(node); return;
   }
   ```
   And add the method:
   ```cpp
   void exec_UnitDeclarationASTNode(const ::bucle::ast::BaseASTNode& node) {
     ::bucle::lower::ops::impl_lower_unit(C_, node,
         "NAME", "IMPLEMENTATION", "INITIALIZATION", "FINALIZATION");
   }
   ```
   Declare `impl_lower_unit` in `include/bucle/compiler/lowering/ops/lower_ops.hpp`.

**Validate:**
```bash
# Compile a unit file — must produce .obj with no 'main' symbol and a mylib_init symbol
pascalli compile --emit obj tests/pascalli/sem/_uses_basic/mylib.pas
# Inspect: should have Greet and mylib_init if mylib has initialization section
```
`run_sem.py` must still pass.

---

##### L9b-6 — Lowering: program preamble and epilogue for unit init/final *(complete — see `done.md`)*

**Goal:** Programs that use units call `{unitname}_init()` at startup (after
`pascal_strings_init`) and `{unitname}_final()` before `ret i32 0` in reverse order.

**Files to change:**

1. `src/compiler/lowering/ops/lower_ops.cpp` — in `impl_lower_program`, after the
   `pascal_strings_init` call:
   ```cpp
   // Call each unit's init function in DFS dependency order.
   if (C.S) {
     for (const auto& unitName : C.S->unitInitNames) {
       const std::string initFn =
           ::bucle::sem::canonicalize_name(unitName, C.identifiersCaseSensitive()) + "_init";
       Function* fn = ensure_fn(C, initFn, C.B.typeVoid(), {});
       (void)C.B.call(*fn, {}, C.B.typeVoid());
     }
   }
   ```
   And before the implicit `ret i32 0` (i.e., before `emit_string_scope_releases` and
   `C.B.ret_i32`), add the finalization epilogue:
   ```cpp
   if (C.S) {
     for (const auto& unitName : C.S->unitFinalNames) {
       const std::string finalFn =
           ::bucle::sem::canonicalize_name(unitName, C.identifiersCaseSensitive()) + "_final";
       // Only call if actually present in BIR (don't declare phantom external functions).
       bool hasFinal = false;
       for (const auto& f : C.M.funcs) if (f.name == finalFn) { hasFinal = true; break; }
       if (!hasFinal) continue;
       Function* fn = ensure_fn(C, finalFn, C.B.typeVoid(), {});
       (void)C.B.call(*fn, {}, C.B.typeVoid());
     }
   }
   ```
   Note: finalization calls are only emitted if the unit actually compiled a `_final`
   function. Since the main program compiles separately from the unit, `C.M.funcs` will
   NOT contain the unit's final function. An alternative: always declare and call
   `unitname_final()` as external and link — if the unit compiled no `_final`, the linker
   will produce an undefined-symbol error. Safer: only call finals that are known to exist
   (require unit to declare a `finalization` section explicitly visible in its interface,
   e.g. add a `hasFinal` boolean to `Context` set by `ModuleResolutionPass` when it detects
   a `FINALIZATION` child in the unit AST).

   **Recommended:** Add `std::unordered_set<std::string> unitFinalSet` to `Context` (set by
   `ModuleResolutionPass` when `get_child(*unitRoot, "FINALIZATION")` is non-null). Then
   the program epilogue checks `C.S->unitFinalSet.count(unitName)` before emitting.

**Validate:**
```bash
pascalli compile --emit ll tests/pascalli/sem/_uses_basic/main.pas
# Should contain: call void @mylib_init()  (if mylib.pas has initialization section)
# Should NOT contain @mylib_final() if mylib has no finalization section
pascalli compile --emit exe tests/pascalli/sem/_uses_basic/main.pas
# Link with mylib.obj -- should produce working exe
python tests/harness/python/run_sem.py
```

---

##### L9b-7 — Update test fixtures and harness *(complete — see `done.md`)*

**Goal:** Promote `_uses_basic` and `_uses_transitive` fixtures from `program`-based to
`unit`-based structure. Update the `_uses_cycle_error` fixture. Validate end-to-end.

**Files to change:**

1. `tests/pascalli/sem/_uses_basic/mylib.pas` — change to unit structure:
   ```pascal
   unit mylib;
   interface
     procedure Greet;
   implementation
     procedure Greet;
     begin writeln('hello from mylib') end;
   initialization
     (* optional: writeln('mylib loaded') *)
   end.
   ```

2. `tests/pascalli/sem/_uses_transitive/b.pas`, `a.pas` — similarly change to unit structure.

3. `tests/pascalli/sem/_uses_cycle_error/a.pas`, `b.pas` — unit structure.

4. Verify that the `_` prefix still excludes from harness discovery (decision to promote
   to full harness is deferred until dynamic mode supports unit files).

5. End-to-end validation:
   ```bash
   pascalli compile --emit obj tests/pascalli/sem/_uses_basic/mylib.pas
   pascalli compile --emit obj tests/pascalli/sem/_uses_basic/main.pas
   # Inspect main.obj: call @mylib_init and call @Greet (if main calls Greet)
   python tests/harness/python/run_sem.py
   ```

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
