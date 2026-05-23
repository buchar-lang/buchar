# BUBAS Hardcoded Lowering Reference

## Sources of Truth

* `languages/bubas/lowering/bubas_lower.json` — canonical contract; drives code generation
* `languages/bubas/lowering/src/lowering_engine.cpp` — generated `GeneratedLowerer` dispatch
* `languages/bubas/lowering/src/context.cpp`
* `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp`

## Entry Point

`generated_lower_entry` in `lowering_engine.cpp` constructs a `LoweringContext`,
creates a `GeneratedLowerer` (setting `lowerExprCallback` and `lowerStmtCallback`),
and calls `lowerer.lowerStatement(&root)`.

This matches the Pascalli pattern: both languages use a generated dispatch class
driven from their respective `<lang>_lower.json` contract. `bir_lowerer.cpp`
is a retained handwritten reference but is no longer called.

## GeneratedLowerer Responsibilities

`GeneratedLowerer` implements:

* post-order expression lowering via `lowerExprTree` + `collect_post_order`;
* statement lowering with terminator guard in `lowerStatement`;
* dispatch to 22 `exec_*` methods covering all BUBAS AST node types;
* each `exec_*` delegates to a shared `impl_*` function from `lower_ops.hpp`.

## Runtime Helpers

`context.cpp` declares BIR runtime helper functions on demand:

* `bubas_print_number`
* `bubas_print_string`
* `bubas_print_newline`
* `bubas_print_tab`
* `bubas_string_from_cstr`
* `bubas_string_concat`
* `bubas_chr`
* `bubas_str_fn`
* `bubas_code`
* `bubas_val`
* `bubas_string_cmp`

Function bodies are materialized later by the backend runtime layer.
