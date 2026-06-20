# BUCHAR Runtime Helpers

BUCHAR runtime materialization is implemented in
`languages/buchar/lowering/src/buchar_runtime.cpp` and registered through
`registerBucharRuntime`.

## Helper Areas

The runtime currently provides BUCHAR-specific helpers for:

* ARC-managed BUCHAR strings;
* checked fixed-string literal initialization, copying, and ARC conversion;
* one terminating fixed-string capacity-overflow diagnostic path;
* string creation, concatenation, equality, and length;
* print variants for integers, floats, booleans, strings, quantities, separators,
  and no-newline forms;
* input and string conversion helpers;
* numeric casts and rounding/truncation helpers;
* quantity formatting helpers used by `.view[...]`, `print`, `show`, and
  related unit-display paths;
* selected math helper wrappers where a BUCHAR-specific wrapper is required.

Core runtime helpers remain in BUCLE infrastructure. BUCHAR-specific runtime
materialization belongs in this file, not in generic LLVM runtime code.
