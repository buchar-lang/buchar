# Generated Source Code vs Development Outputs

**Scope:** Where generated artifacts live, what gets committed, and how this applies to the lexer and parser.
**Audience:** contributors
**Status:** adopted

## Definitions

* **Generated source code (shipped):** Code checked into the repository, built as part of the product. It is generated **by our tools**, but treated like normal source once committed.

  * Location: `include/buchar/generated/**`, `src/generated/**`
  * Example: a hard‑coded recursive‑descent parser/lexer produced from a grammar.

* **Development outputs (ephemeral):** Build‑time or local artifacts used during development, **not committed**.

  * Location: `out/generated/**` (gitignored)
  * Example: preview of generated files, debug traces, intermediate IR.

## Philosophy

1. **Fast, reproducible builds for users**
   End‑users shouldn’t need generator toolchains to build the project. We ship a blessed snapshot in `src/generated/**`.

2. **Editable, reviewable diffs**
   Generated sources live in the tree so changes are code‑reviewable. We enforce deterministic generation to make diffs meaningful.

3. **Safe iteration for developers**
   During development, generators emit to `out/generated/**` for experimentation. Once stable, we copy vetted outputs into `src/generated/**`.

## Workflow

1. **Iterate**

   * Run generator to `out/generated/**`.
   * Test locally (examples, CLI, unit tests).
2. **Promote**

   * Copy selected files to `src/generated/**` and `include/buchar/generated/**`.
   * Ensure file headers include provenance (see below).
3. **Review & commit**

   * Commit generated files with clear message (include generator version, grammar commit).

### Provenance banner (recommended)

Each generated file should start with:

```cpp
// GENERATED FILE — DO NOT EDIT MANUALLY
// Source: grammar X (commit <hash>)
// Tool: buchar gen v<version> (config <hash>)
// Timestamp: <UTC ISO8601>
```

## CI policy

* CI can re‑run generators and **diff** against committed `src/generated/**`.
* If diffs appear, CI warns/fails with instructions to regenerate & promote.
* This keeps generated code honest without forcing generators on end users.

## Lexer & Parser application

### Lexers

* **Dynamic lexer:** Built from `LexerSpec` at runtime; used by `--lexer syntax` and `--lexer ini:<file>`.
* **Generated lexer (hard‑coded):** Produced once from a grammar; used by `--lexer generated`.

  * Shipped in `src/generated/lexer/**` and `include/buchar/generated/**`.
  * Selected at runtime; no conditional compilation required.

### Parsers

* **Dynamic parser:** A generic engine that builds AST using the syntax tree (already implemented).
* **Generated parser:** Grammar‑specific recursive‑descent code (`processTerm()`, `processNode()`, …).

  * Shipped like the generated lexer: `src/generated/parser/**`.
  * Offers maximum runtime speed; regenerated when grammar evolves.

## CMake wiring (sketch)

```cmake
add_library(buchar_generated_lexer STATIC src/generated/lexer/lexer_spec.cpp)
target_include_directories(buchar_generated_lexer PUBLIC include)

add_library(buchar_generated_parser STATIC src/generated/parser/*.cpp)
# link where needed

# dev-only run target (optional)
add_custom_target(run_gen
  COMMAND buchar gen --grammar grammar/main.syn --out out/generated
  WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}
)
```

## FAQs

* **Why not always generate on build?**
  Toolchain availability, platform friction, and nondeterminism risks. We prefer a committed snapshot for end users.

* **What if a user wants to regenerate?**
  They can install the `buchar` tools and run `buchar gen` to refresh `out/generated/**`, then promote as needed.

* **What about binary blobs?**
  Avoid. Prefer readable generated C++ we can diff.

## Summary

* **Dev outputs** live under `out/generated/**` and are ephemeral.
* **Shipped generated sources** live under `src/generated/**` & `include/buchar/generated/**` and build like normal code.
* This balances developer agility with user‑friendly builds and reviewable history.
