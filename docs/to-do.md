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

### Semantic JSON interpretation and side-by-side validation

* Use this comparison loop to tighten the semantic instruction vocabulary and the JSON contract before implementing `bucle gen sem`.

## Finished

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
