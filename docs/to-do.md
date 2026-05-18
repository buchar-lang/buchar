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

* **L1b — Strings on ARC** *(complete — see `done.md`)*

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

#### L9 — Unit imports via `uses` clause (Option 2 / Stage 1)

Architecture summary — `uses A, B;` is a grammar construct that produces a
`UsesClauseASTNode`. A new pure-C++ `ModuleResolutionPass` runs first in the semantic
pipeline (before `build-scopes`). It performs DFS over the uses list, parses each unit
file using the language provider, extracts all top-level declarations into a per-unit
`ScopeKind::Unit` scope, and stores the scopes in `Context.unitScopes`.
`helpers::bindIdentifier` is extended to scan `unitScopes` after the normal parent-chain
lookup fails. Each imported symbol is created with `isExternal = true` so the lowerer
emits external BIR declarations and LLVM `declare`. Separate compilation: both the
unit's `.o` and the program's `.o` are linked by LLD.

Transitive dependencies: DFS order ensures a unit's own `uses` are resolved before that
unit's symbols are added to the caller's unit scope. Cycle detection: a "currently resolving"
`std::unordered_set<std::string>` guards against A → B → A loops; cycle → compile error.
Direct-import-only visibility: P sees only units named in P's own `uses` clause;
transitive symbols require explicit import.

---

##### L9-1 — Grammar + AST JSON: `uses` clause and `UsesClauseASTNode`

**Goal:** Parser produces `UsesClauseASTNode` for `uses A, B;` and the node is attached
to `ProgramDeclarationASTNode.USES`. All other passes see the new node but ignore it (no
behavior change yet).

**Files to change (canonical sources):**

1. `languages/pascalli/ast/pascalli_ast.json` — two additions:

   * In the `pascalli_declarations` group, add `UsesClauseASTNode` with one field:
     `UNITS` (kind `child` — head of a `SequenceItemASTNode` chain; each ITEM is an
     `IdentifierASTNode` with role `uses_unit_name`).
   * Add field `USES` (kind `child`, optional) to `ProgramDeclarationASTNode`.

2. `languages/pascalli/grammar/modules/pascalli_declarations.bgsyn` — two additions:

   * New rule `<uses_clause>` that parses `'uses' <identifier> [',' <identifier>]* ';'`
     and produces a `UsesClauseASTNode` whose `UNITS` field is the head of a
     `SequenceItemASTNode` chain (same linked-list pattern as `<program_body>` declarations).
     Each identifier node gets role `uses_unit_name`.
   * Modify `<program_sequence>` to accept an optional `<uses_clause>` between
     `<program_declaration>` and `<program_body>`, and assign it to
     `ProgramDeclarationASTNode.USES`.

**Regenerate and submit:**

```bash
bucle submit --language pascalli --what parser
cmake --build out\build\clang-release-win -- -j 1
```

**Validate:** Run `pascalli parse` on a `.pas` file with `uses Foo;` and verify the
printed AST shows `UsesClauseASTNode` under `ProgramDeclarationASTNode.USES`.
Run `python tests/harness/python/run_sem.py` — must still pass (no semantic change yet).

---

##### L9-2 — BUCLE semantic model: `ScopeKind::Unit`, `Context.unitScopes`, `bindIdentifier`

**Goal:** Extend the BUCLE semantic core with the unit-scope concept. No behavior visible
until the ModuleResolutionPass populates `unitScopes` in L9-3.

**Files to change:**

1. `include/bucle/compiler/sem/scope.hpp` — add `Unit` to `ScopeKind` enum:

   ```cpp
   enum class ScopeKind { Global, Unit, Routine, Block, Loop, Conditional, Type };
   ```

2. `include/bucle/compiler/sem/context.hpp` — add two fields to `Context`:

   ```cpp
   std::string sourceFilePath;          // set by compile engine; used by ModuleResolutionPass
   std::vector<const Scope*> unitScopes; // populated by ModuleResolutionPass; ordered by import
   ```

3. `src/compiler/sem/helpers.cpp` — extend `bindIdentifier` (around line 195):
   after `lookupSymbol(scope, name, package)` returns `nullptr`, scan `unitScopes`:

   ```cpp
   if (!symbol) {
     const std::string key = canonical_name(package, name);
     for (const Scope* us : sem.unitScopes) {
       auto it = us->names.find(key);
       if (it != us->names.end()) { symbol = it->second; break; }
     }
   }
   ```

   `canonical_name` is already a file-local helper in `helpers.cpp` — no new include needed.

4. `src/cli/cmd/compile_engine.cpp` — in `run_pipeline_on_ast`, set `sem.sourceFilePath`
   from the `path` argument before running the pass manager. Look for where
   `bucle::sem::Context` is constructed and add: `sem.sourceFilePath = path;`.

**Validate:** Build only. `run_sem.py` must still pass.

---

##### L9-3 — `ModuleResolutionPass`: DFS resolution, parse, symbol injection

**Goal:** Implement the core pass that converts `UsesClauseASTNode` into populated
unit scopes in `Context.unitScopes`. Wire it as the first semantic pass for PASCALLI.

**New files:**

* `languages/pascalli/sem/include/bucle/langs/pascalli/sem/module_resolution_pass.hpp`
  — declares `class ModuleResolutionPass : public ::bucle::passes::ASTPass`.
* `languages/pascalli/sem/src/module_resolution_pass.cpp`
  — implements the pass and registers its factory.

**Algorithm (implement in `module_resolution_pass.cpp`):**

```text
class ModuleResolutionPass:
  run(root, ASTPassContext& ctx):
    sem = ctx.sem
    Find UsesClauseASTNode under root's USES field.
    If absent: return true (no uses clause — single-file program).
    Walk the UNITS SequenceItemASTNode chain; collect unit name strings.
    For each name: call resolveUnit(name, sem, resolving={}, resolved={}).
    return true.

resolveUnit(name, sem, inProgress, resolved):
  If name in resolved: return.  // cached
  If name in inProgress:
    sem.errors.push_back("circular dependency: ... -> " + name)
    return.
  inProgress.insert(name).

  // File discovery: same directory as sem.sourceFilePath, then configured paths.
  dir = parent_path(sem.sourceFilePath)
  file = dir / (name + ".pas")
  If file does not exist: sem.errors.push_back("unit not found: " + name); return.

  // Parse the unit file using the PASCALLI provider.
  provider = ProviderRegistry::instance().make("pascalli")
  spec = provider->lexer_spec()
  unique_ptr<BaseASTNode> unitRoot
  if (!provider->parse_file_with_spec(file.string(), unitRoot, spec)):
    sem.errors.push_back("failed to parse unit: " + name); return.

  // Recurse: resolve any units this unit itself uses.
  Find UsesClauseASTNode in unitRoot's USES field.
  For each sub-unit name: resolveUnit(subName, sem, inProgress, resolved).

  // Extract top-level declarations from the unit's DECLARATIONS sequence.
  // Walk ProgramDeclarationASTNode.DECLARATIONS (SequenceItemASTNode chain).
  // ProcedureDeclarationASTNode / FunctionDeclarationASTNode:
  //   extract IDENT text; create Symbol(kind=Procedure/Function, isExternal=true).
  // VarDeclarationItemASTNode: extract IDENTIFIERS sequence;
  //   create Symbol(kind=Variable, isExternal=true) for each.
  // ConstDeclarationItemASTNode: extract IDENT; create Symbol(kind=Constant).
  // TypeAliasDeclarationItemASTNode: extract IDENT; create Symbol(kind=TypeName).
  // Set declNode = the declaration AST node from the unit's AST.

  // Create unit scope and populate it.
  Scope* us = sem.createScope(ScopeKind::Unit, /*parent=*/nullptr)
  for each symbol: canonical name -> us->names[key] = sym
  sem.unitScopes.push_back(us)

  inProgress.erase(name)
  resolved.insert(name)
```

Note: `inProgress` and `resolved` are pass-local sets passed by reference through the
recursion. Use `std::filesystem::path` for file path construction (already available in
the compile engine; check CMakeLists for the target's link libraries).

**CMakeLists update:** Add `module_resolution_pass.cpp` to the source list of the
`pascalli_sem` CMake target (in `languages/pascalli/sem/CMakeLists.txt` or equivalent
in the root `CMakeLists.txt`).

**Pass registration:** In `languages/pascalli/sem/src/module_resolution_pass.cpp`
(static initializer or called from `register_pascalli_semantic_passes()`):

```cpp
::bucle::passes::registerAstPassFactory(
    "PascalliModuleResolutionAST",
    []() { return std::make_unique<ModuleResolutionPass>(); });
```

**Control panel wiring** in `languages/pascalli/interface/src/pascalli_control_panel.cpp`:

* Add alias: `registerAstPassAlias("pascalli", "resolve-uses", "PascalliModuleResolutionAST");`
* Prepend to the default plan:

  ```cpp
  bucle::passes::registerDefaultAstPassPlan("pascalli",
      { "resolve-uses", "build-scopes", "collect-decls",
        "resolve-names", "resolve-builtins", "resolve-types" });
  ```

**Validate:**

* Build.
* Create a minimal two-file test: `myunit.pas` with one procedure, `main.pas` with
  `uses MyUnit; program...` that calls the procedure.
* Run `pascalli compile main.pas` — verify no "undefined symbol" error on the call.
  (Full linking not expected until L9-4; semantic resolution must succeed.)
* Run `run_sem.py` — must still pass on existing tests.

---

##### L9-4 — Lowering: external symbol declaration

**Goal:** Calls to symbols with `isExternal = true` lower to external BIR function
declarations and LLVM `declare` directives. The result can be linked with the compiled
unit's `.o` by LLD.

**Approach — determine during implementation (decision point):**

Inspect `languages/pascalli/lowering/src/bir_lowerer.cpp` at the point where
procedure/function calls are lowered. Currently `isForwardOrExternal` detects `forward`
and `external` keyword markers in the AST text. For unit imports, the mechanism is
`Symbol.isExternal` set by `ModuleResolutionPass`.

Two sub-tasks:

1. **BIR function stub emission:** When the lowerer encounters a call to a function
   whose `Symbol.isExternal == true`, it must ensure a BIR `Function` entry exists in
   the current `bir::Module` with the correct name and signature but no blocks
   (declaration-only). Check whether the existing `isForwardOrExternal` path already
   handles this; if not, add a parallel check on `Symbol.isExternal`.

2. **LLVM `declare` emission:** Inspect the LLVM backend file. Verify that when
   lowering a BIR `Function` with no blocks, it emits `llvm::Function` with
   `ExternalLinkage` and no body. If it currently asserts on bodyless functions,
   add the guard.

**Validate end-to-end:**

```bash
pascalli compile myunit.pas   # produces myunit.o
pascalli compile main.pas     # produces main.o (external declaration for unit proc)
lld-link main.o myunit.o ...  # or the existing link step in compile_engine.cpp
```

---

##### L9-5 — Integration tests and golden harness

**Goal:** Three regression test cases; `run_sem.py` passes on all.

**Test cases to create under `tests/pascalli/sem/`:**

* `uses_basic/` — `main.pas` uses one unit (`mylib.pas`) that declares one procedure;
  main calls it. Validates: symbol resolved, no errors, BIR contains an external
  function declaration.
* `uses_transitive/` — `main.pas` uses `a.pas`; `a.pas` uses `b.pas`; `b.pas`
  declares a procedure. Validates: `b` is resolved before `a`; `main` sees `a`'s
  symbols but not `b`'s directly (error expected on direct use without `uses b`).
* `uses_cycle_error/` — `a.pas` uses `b.pas`; `b.pas` uses `a.pas`. Validates:
  compile error "circular dependency" is reported and no crash occurs.

**Run:**

```bash
python tests/harness/python/update_golden_sem.py --write-missing tests/pascalli/sem/uses_basic
python tests/harness/python/update_golden_sem.py --write-missing tests/pascalli/sem/uses_transitive
python tests/harness/python/update_golden_sem.py --write-missing tests/pascalli/sem/uses_cycle_error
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
