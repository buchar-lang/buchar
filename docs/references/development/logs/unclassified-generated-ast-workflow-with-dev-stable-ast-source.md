# Generated AST workflow with Dev/Stable AST source support (commit 5a26088)

* Added manifest-driven `bucle gen ast --language <lang>`.
* Added Phase 1 AST emitter in `bucle_cppgen`.
* Added first full Pascalli AST contract: `languages/pascalli/ast/pascalli_ast.json`.
* Generated full Pascalli AST scaffolding into `out/generated/.../ast` including typed visitor, `registry.cpp`, `registry.hpp`, `accept_hook.hpp`.
* Generalized `bucle submit` to support manifest-declared artifacts (not only lexer/parser).
* Added separate `BUCLE_LANG_<LANG>_AST_SOURCE=Dev|Stable` CMake source selection.
* Validated: generated AST built, parsed, compiled to LLVM IR, and ran successfully.
