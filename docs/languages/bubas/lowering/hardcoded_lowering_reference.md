# BUBAS Hardcoded Lowering Reference

## Sources of Truth

* `languages/bubas/lowering/src/lowering_engine.cpp`
* `languages/bubas/lowering/src/bir_lowerer.cpp`
* `languages/bubas/lowering/src/context.cpp`
* `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp`

## Entry Point

`generated_lower_entry` constructs a BUBAS `Context`, creates
`BirLowererVisitor`, and calls `root.accept(visitor)`.

Unlike Pascalli's current generated dispatch engine, BUBAS hardcoded lowering is
still a direct visitor path. The dynamic path uses the package/interpreter path.
Parity depends on the handwritten visitor and shared op implementations remaining
behaviorally equivalent.

## Visitor Responsibilities

`BirLowererVisitor` implements:

* post-order expression lowering;
* statement lowering with terminator guards;
* lazy numeric and string variable allocation;
* state-machine program construction;
* FOR/NEXT pre-scan and loop records;
* GOTO/GOSUB/RETURN control transfer;
* arrays and row-major subscript lowering;
* string literals, string variables, concat, comparison, and string functions;
* PRINT and STOP runtime calls.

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
