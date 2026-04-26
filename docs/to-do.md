# BUCLE / BUCHAR / PASCALLI To-Do

This file tracks planned, ongoing, and finished work in the repository at a coarse engineering level.

## Planned

### Generated AST / SEM roadmap

* Only after AST generation is trusted, proceed with `bucle gen sem -l <language>`.

### Semantic generation contract

* Define `bucle gen sem -l <language>` as a hybrid generator, not as a promise to synthesize every semantic rule from JSON.
* Start the sem contract with declarative items that are genuinely table-driven, for example:
  * builtin names and builtin kinds
  * canonical scalar type names
  * identifier canonicalization / case-sensitivity policy
  * declaration categories
  * operator typing tables
  * simple constant-folding tables
* Generate semantic tables, scaffolding, and pass skeletons before attempting full pass synthesis.
* Keep custom semantic and lowering hooks as first-class supported extension points.
* Allow language-specific custom semantic/lowering units to be referenced from `<lang>_sem.json`, generated into the Dev tree, and later promoted into Stable through `submit`.
* Keep the sem contract aligned with the current architecture:
  * AST stays source-oriented
  * semantic context stays AST-adjacent
  * BIR stays the shared execution-oriented IR
  * LLVM remains backend realization only

* Thread identifier case-sensitivity policy from language manifests into shared semantic helpers, so Pascalli can later switch from case-sensitive to ISO-Pascal-compatible case-insensitive identifier handling without semantic-pass rewrites.
* Implement semantic dump / inspection tools for `bucle::sem`, then expose them in CLI commands.
* Extend Pascalli lowering beyond the current scalar subset:
  * real arithmetic
  * fuller boolean semantics
  * richer string semantics
  * general procedure/function calls
  * more complete control-flow lowering
* Design a clearer long-term runtime ABI naming and ownership strategy.
* Implement console input later (`read` / `readln`), but not before the output/runtime boundary is stable enough.
* Decide whether the runtime should remain LLVM-materialized or later be externalized into a separately built runtime library.

## Ongoing

* Refactoring the Pascalli lowering pipeline from syntax-driven lowering to semantic-aware lowering.
* Preparing BUCLE semantic and lowering infrastructure so work done for PASCALLI remains reusable for BUCHAR.
* Keeping the shared backend generic while moving language/runtime policy into cleaner semantic and runtime layers.

### Pascalli lowering completion roadmap — ✓ all 7 phases complete

All Pascalli constructs that were already parsed and semantically analysed now compile correctly to LLVM IR and produce runnable executables. See the Finished section for per-phase detail.

### Semantic JSON interpretation and side-by-side validation

* Use this comparison loop to tighten the semantic instruction vocabulary and the JSON contract before implementing `bucle gen sem`.

### `bucle gen sem` roadmap

* Treat `bucle gen sem` as the second backend for the already working semantic JSON contract.
  * The dynamic interpreter in `bucle.exe` is already implemented and is the reference executor.
  * The goal of `bucle gen sem` is to generate native hardcoded C++ semantic passes from the same contract, not to redesign semantics again.
* Reuse the existing manifest wiring.
  * `manifest.json` already leads to `<lang>_sem.json` through `sem.main`.
  * `bucle gen sem` should adopt the same source-of-truth path resolution that is already used by dynamic semantic execution.
* Keep the generated output root for semantic code at:
  * `out/generated/languages/<language>/sem`
* Use the first correctness gate as a pragmatic one:
  * manual inspection that the generated C++ semantics clearly and faithfully reflect the existing handwritten Pascalli semantic passes
  * only after that broaden to compile-time and runtime equivalence validation

#### Phase 1: shared semantic package model

#### Phase 2: semantic contract validation layer

#### Phase 3: opcode-to-helper mapping

#### Phase 4: interpreter refactor onto model + validator + helpers

#### Phase 5: semantic C++ emitter

#### Phase 6: `bucle gen sem`

#### Phase 7: first validation of generated semantic C++

## Finished

### Pascalli lowering — Phase 7: test golden updates and new test cases

* Golden updates already performed in Phase 1 (`comparison_assignment_boolean`, `integer_relations_boolean_output`).
* New sem harness test cases added across all phases; total coverage at completion: 23 tests.
* `break`/`continue` in a while loop: `break_continue` test — skips `i=3` via `continue`, exits at `i=6` via `break`.
* `for`/`downto`: `for_downto` test — counts 3, 2, 1.
* All 23 tests green on `run_sem.py` (dynamic + hardcoded modes).

### Pascalli lowering — Phase 6: real-type arithmetic and boolean semantics

* `BinaryOperatorASTNode::visit`: reads `resolved_type` of the node (`fp`) and of the LHS (`fpCmp`).
  * Arithmetic ops (`+`, `-`, `*`, `/`): emit `add_f64`/`sub_f64`/`mul_f64`/`fdiv_f64` when `fp`, integer otherwise.
  * Pascal `/` always produces a real result; `div` is always integer truncating division.
  * Relational ops (`=`, `<>`, `<`, `<=`, `>`, `>=`): emit `fcmp_f64` when operands are Real, `icmp_i64` otherwise.
  * Bitwise/logical ops (`and`, `or`, `xor`, `shl`, `shr`): always integer — no change.
* `UnaryOperatorASTNode::visit`:
  * `-` on Real: `sub_f64(0.0, v)`.
  * `not` on Boolean: `xor_i64(v, const_i1(true))`. Note: `xor_i64` tags the BIR instruction as i64 type (that is what the builder helper sets), but in the LLVM lowering `B.CreateXor(L, R)` infers the i1 result type from the actual LLVM operand types — both operands are i1 values, so the generated LLVM IR is a correct `xor i1 %v, 1`. The BIR type tag is for display/introspection only; the LLVM type is always derived from the operands. This is consistent with how `icmp_i64` produces i1 results even though the helper name says i64.
  * `-` on Integer / `not` on Integer: unchanged.
* Added 2 new sem harness test cases: `real_arithmetic`, `boolean_not`.
* Build: 3 objects, zero warnings. `run_sem.py` → OK (21 tests).

### Pascalli lowering — Phase 5: labels and goto

* Added `Context::labelBlocks` (label name → `BasicBlock*`); saved/restored in `lowerSubroutineBody`.
* Added `BirLowererVisitor::getOrCreateLabelBlock` — lazily creates a block in `C.currentFn` on first reference, saves/restores `C.B.BB` to avoid displacing the builder, returns a stable `std::deque`-backed pointer.
* `LabelEntryPointASTNode::visit`: fall-through branch if current block is unterminated, position at label block, lower attached statement.
* `GotoStatementASTNode::visit`: get-or-create label block, emit unconditional branch if current block is unterminated.
* Fixed forward-goto dead-code scenario: `CompoundStatementASTNode::visit` now bypasses the `lowerStatement` terminator guard specifically for `LabelEntryPointASTNode` via `dynamic_cast`. Regular statements are still skipped as dead code; label blocks are always processed since they may have predecessors from other goto statements.
* Added 2 new sem harness test cases: `goto_forward` (skips dead code), `goto_loop` (backward goto simulating a loop).
* Build: 5 objects, zero warnings. `run_sem.py` → OK (19 tests).

### Pascalli lowering — Phase 4: procedures and functions

* Added `Context::resultSlot`, `resultType`, `symToFn` fields.
* `IdentifierASTNode::visit` extended: Function symbols with `resultSlot != kNoValue` map to the result slot (for `F := expr`) or load from it (for reading `F`).
* `ProcedureDeclarationASTNode::visit` and `FunctionDeclarationASTNode::visit` now create BIR `Function` objects, register in `symToFn`, and call `lowerSubroutineBody`.
* `lowerSubroutineBody`: saves/restores context, creates entry block, allocates param slots via `Op::Arg` + alloca + store, allocates result slot for functions, lowers implementation sequence, emits return terminator.
* `FunctionCallASTNode::visit` emits a `call_v` using args already in `C.val` (post-order guarantees children are visited first — no re-evaluation).
* General `ProcedureCallStatementASTNode` calls (non-builtin) resolved via `symToFn`.
* `forward`/`external` detection: checks if IMPLEMENTATION's first item is a `StringASTNode`.
* `read`/`readln` guarded with early return to prevent crashes.
* Fixed double-eval bug: `FunctionCallASTNode::visit` must NOT call `lowerExprTree(ARGUMENTS)`.
* Added 2 new sem harness test cases: `proc_call_basic`, `func_call_basic`.
* Build: 3 objects, zero warnings. `run_sem.py` → OK (17 tests).

### Pascalli lowering — Phase 3: control flow

* Implemented `if`/`else`, `while`, `repeat`/`until`, `for`/`to`/`downto`, `break`/`continue`, `case`/`otherwise`.
* Added `LoopContext` struct and `loopStack` to Context; `break` → loop exit, `continue` → loop header/step.
* Added `blockCounter` + `freshLabel()` to Context for unique block names.
* Fixed two iterator-invalidation bugs caused by `std::vector::push_back` reallocating under active raw pointers:
  * `Function::blocks` changed from `std::vector<BasicBlock>` to `std::deque<BasicBlock>` (`function.hpp`) — prevents BasicBlock* invalidation during block creation.
  * `Module::funcs` changed from `std::vector<Function>` to `std::deque<Function>` (`module.hpp`) — prevents Function*/currentFn invalidation when runtime-hook stubs are added during lowering.
* Added `<vector>` include to `bir_lowerer.cpp` (used by case statement's local vectors).
* Added 5 new sem harness test cases: `if_else_basic`, `while_countdown`, `repeat_until_basic`, `for_to_basic`, `case_basic`.
* Build: 17 objects, zero warnings. `run_sem.py` → OK (15 tests).

### Pascalli lowering — Phase 2: statement-level lowering architecture

* Added `Context::currentFn` to track the BIR function currently being built.
* Added `BirLowererVisitor::lowerStatement` — null/terminator guard + `accept(*this)` dispatch.
* Added `BirLowererVisitor::lowerExprTree` — `collectPostOrder` + visit each node (unchanged post-order for expressions).
* `CompoundStatementASTNode::visit` is now the sequential statement driver: iterates STATEMENTS via `forEachSequenceItem`, calls `lowerStatement` per item.
* `AssignmentStatementASTNode::visit` and `ProcedureCallStatementASTNode::visit` call `lowerExprTree` on sub-expressions before emitting.
* `ProgramDeclarationASTNode::visit` body walk replaced with `lowerStatement(mainNode)`.
* Build: 5 objects, zero warnings. `run_sem.py` → OK (all existing goldens unchanged).

### Pascalli lowering — Phase 1: BIR / LLVM infrastructure

* Added `Op::Arg` instruction opcode for function-parameter access inside a callee body.
* Added `Builder` helpers: `br`, `cond_br`, `ret_void`, `ret_val`, `call_v`, `typeFnV`, `arg`, `add_f64`, `sub_f64`, `mul_f64`, `fdiv_f64`, `fcmp_f64`.
* Wired `Op::Icmp`, `Op::Fcmp`, `Op::Br`, `Op::CondBr`, `Op::Arg` in `bir_to_llvm.cpp`.
* Added dedicated print cases for `Op::Arg`, `Op::Br`, `Op::CondBr` in `printer.cpp`.
* Fixed `comparison_assignment_boolean` and `integer_relations_boolean_output` goldens — previously captured broken icmp-not-lowered behavior; now correct.
* Build: 17 objects, zero warnings, all-pass on `run_sem.py`.

### AST roadmap and contract design

* Defined `manifest.json` as the entry point for AST/SEM generation while keeping detailed contracts in dedicated files such as:
  * `languages/<lang>/ast/<lang>_ast.json`
  * `languages/<lang>/sem/<lang>_sem.json`
* Extended manifest-based AST generation configuration with:
  * `ast.main`
  * `ast.outRoot`
  * `ast.enabled`
* Defined the AST generation contract as source-shaped node description rather than lowering policy.
* Split the AST contract into:
  * AST Engine-facing data
  * visitor / pass-facing data
* Defined the AST Engine-facing contract to cover:
  * node class name
  * batch / module name
  * scalar fields with names and scalar types
  * child node fields with names
  * optional defaults
  * optional field roles / metadata
  * generated registration names
* Defined the visitor / pass-facing contract to cover:
  * forward declaration generation
  * typed visitor overload generation
  * language-level visitor interface generation
  * generated registration of all nodes into the language AST registry
* Kept the contract broad enough for:
  * simple expression trees
  * declaration-oriented languages
  * statement/block languages
  * call-heavy languages
  * expression-oriented languages
* Kept the generic core `bucle::ast::IAstVisitor` as the shared visitor root.
* Treated typed visitors as generated language scaffolding instead of mandatory handwritten boilerplate.
* Preserved room for handwritten language-specific AST support files and visitor extensions where needed.

### Phase 1 AST generation

* Added the first manifest-driven `bucle gen ast --language <lang>` implementation.
* Added the first Pascalli AST contract carrier:
  * `languages/pascalli/ast/pascalli_ast.json`
* Phase 1 AST generation now emits into:
  * `out/generated/languages/<lang>/ast`
* The first generated Pascalli subset covers:
  * `pascalli_values`
  * `pascalli_arithmetic`
  * `pascalli_statements`
* Phase 1 also emits:
  * a generated registry source
  * a generated typed visitor header

### AST promotion and Dev-mode validation

* `bucle submit` now supports manifest-declared artifacts beyond the old hardcoded `lexer|parser` set.
* Pascalli manifest wiring now includes:
  * `ast`
  * `lexer`
  * `parser`
* Added separate AST source selection in CMake:
  * `BUCLE_LANG_<LANG>_AST_SOURCE=Dev|Stable`
* Validated Pascalli with:
  * stable parser/lexer sources
  * generated AST in Dev mode
* Confirmed the generated Pascalli AST can:
  * build as the active frontend AST source
  * parse
  * compile to LLVM IR
  * emit and run an `.exe` successfully
* Generated AST support files now also include:
  * `accept_hook.hpp`
  * `registry.hpp`
* The generated Pascalli AST tree is now self-contained enough that:
  * generated `registry.cpp` no longer depends on stable `registry.hpp`
  * generated node headers no longer depend on stable `accept_hook.hpp`

### Semantic infrastructure

* Added shared `bucle::sem` core and threaded it through AST pass execution.
* Added a shared semantic execution entrypoint in BUCLE so compile flow no longer owns hardcoded semantic-pass execution directly.
  * The current Phase 1 behavior is unchanged:
    * both existing compile flows still execute the native C++ semantic passes
  * This boundary is the preparation point for later:
    * JSON-interpreted dynamic semantics in `bucle.exe`
    * generated C++ semantic passes in hardcoded mode
* Finished refactoring the hardcoded semantic path onto the shared semantic runner.
  * Compile flow now receives semantic results from the semantic runner as a standalone stage.
  * BIR pass management is separate from semantic execution again.
  * Validated against the current Pascalli reference path:
    * semantic dump content matched modulo stdout interleaving of the final `wrote ...` status line
    * LLVM IR output matched exactly
    * executable console output matched exactly
    * hardcoded BIR emission still worked
* Added the first concrete Pascalli semantic contract carrier:
  * `languages/pascalli/sem/pascalli_sem.json`
* Added a shared semantic printer for `bucle::sem::Context`.
  * `bucle compile --print-sem` now dumps semantic tables after semantic analysis.
  * `pascalli compile --print-sem` now dumps semantic tables after semantic analysis.
* Added Pascalli semantic passes for:
  * scope construction
  * declaration collection
  * name resolution
  * builtin resolution
  * basic type resolution
* Finalized a generator-oriented semantic pass contract and instruction vocabulary so future semantic contracts can target:
  * an interpreted semantic rule engine
  * generated C++ semantic passes
  * a possible AST Engine-backed semantic executor
* Implemented the semantic JSON loader and interpreter in `bucle.exe`.
  * `bucle --mode dynamic` now loads `manifest.json`, follows `sem.main`, and interprets the semantic JSON package.
  * The current interpreter supports the Pascalli semantic package and its named JSON hooks.
  * `pascalli.exe` and `buchar.exe` remain hardcoded compilers.
* Extended semantic execution so the existing `bucle --mode dynamic|hardcoded` split now controls the semantic engine as well.
  * `dynamic` mode uses interpreted semantic JSON.
  * `hardcoded` mode uses native C++ semantic passes.
  * No separate `--sem-json` option is needed.
* Added Pascalli JSON semantic hook registration and native hook implementations for the current hybrid semantic contract.
* Completed the first side-by-side semantic comparison loop on the focused Pascalli sample `local/playground/pascalli/write_typed_001.pas`.
  * Semantic tables match the current hardcoded Pascalli behavior modulo normal CLI stdout interleaving of the final `wrote ...` line.
  * BIR output matches exactly.
  * LLVM IR output matches exactly.
  * Dynamic-mode emitted executable output matches exactly.
* Completed Phase 1 of the `bucle gen sem` roadmap.
  * Added a shared typed semantic package model.
  * Dynamic semantic execution now loads semantic JSON into the shared package model before interpretation.
  * The interpreter now consumes the shared package model rather than executing raw `nlohmann::json` directly.
* Completed Phase 2 of the `bucle gen sem` roadmap.
  * Added a reusable semantic contract validator layer.
  * Dynamic semantic execution now validates the loaded semantic package and selected pass list before interpretation.
  * Structural semantic-pass checks such as dependency ordering, supported traversal modes, supported opcodes, referenced tables, and declared hooks are no longer owned only by the interpreter path.
* Completed Phase 3 of the `bucle gen sem` roadmap.
  * Added shared semantic helper families for scope lookup/ownership, symbol declaration and lookup, builtin binding, type/category writes, constant writes, and operator typing.
  * The dynamic interpreter now routes semantic opcode behavior through the shared helper layer rather than keeping those operations only inside `src/sem/interpreter.cpp`.
  * This establishes the helper surface that future generated semantic C++ can call directly.
* Completed Phase 4 of the `bucle gen sem` roadmap.
  * The semantic interpreter is now a thinner executor over:
    * the shared semantic package model
    * the shared semantic validator
    * the shared semantic helper layer
    * the existing hook registry
  * Pass selection and execution-order resolution now happen before interpretation rather than inside the interpreter body.
  * `bucle.exe` keeps the dynamic interpreter as the reference backend for future generated semantic code.
* Completed Phase 5 of the `bucle gen sem` roadmap.
  * Added a semantic C++ emitter in `src/core/cppgen/`.
  * The emitter now generates:
    * a native semantic package builder
    * generated semantic pass classes
    * generated semantic pass registration
  * The generated semantic C++ keeps handwritten hook implementations external and only emits the hook call sites.
* Completed Phase 6 of the `bucle gen sem` roadmap.
  * `bucle gen sem --language <lang>` now exists.
  * It resolves the semantic package through the manifest-driven `sem.main` path, validates it, and emits generated semantic C++ under `out/generated/languages/<language>/sem`.
* Completed Phase 7 of the `bucle gen sem` roadmap.
  * First correctness check by manual inspection was completed on the generated Pascalli semantic C++.
  * Added separate `BUCLE_LANG_<LANG>_SEM_SOURCE=Dev|Stable` source selection in CMake.
  * Pascalli was built successfully with generated semantic sources in `SEM Dev` mode.
  * The semantic parity harness passed with generated Pascalli semantic C++ as the active hardcoded semantic path:
    * semantic dump
    * BIR
    * LLVM IR
    * executable output

### Semantic-aware lowering

* Lowering now consumes semantic context instead of relying only on raw syntax.
* Added semantic-aware Pascalli lowering for:
  * identifiers
  * assignments
  * variable-backed storage slots
  * typed `write/writeln`

### Shared BIR / LLVM path

* Added working support for:
  * `alloca`
  * `load`
  * `store`
* Added BIR constants for floating-point and C-string values.

### Output runtime cleanup

* Typed output is now available for:
  * integer
  * real
  * boolean
  * string
  * newline
* Output runtime implementation was moved out of shared `BIR -> LLVM` lowering into a dedicated runtime layer:
  * `include/bucle/runtime/llvm_runtime.hpp`
  * `src/runtime/llvm_runtime.cpp`

## Notes

Current policy:

* PASCALLI remains the active proving ground.
* BUCLE architecture changes should keep the door open for BUCHAR.
* Final fixes must remain in canonical sources, not only in generated outputs.
* AST and SEM generation should be introduced sequentially:
  * first AST generation
  * then generalized submit/promotion
  * then Dev/Stable AST source modes
  * then hybrid SEM generation
