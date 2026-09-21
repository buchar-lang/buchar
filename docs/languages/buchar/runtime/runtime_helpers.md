<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

Collection runtime materialization also supports the active dynamic-array,
list, and set paths: allocation and destruction, resize/copy behavior, supported
aggregate/ARC element handling, list mutation, set hashing/equality/rehash, and
module-global cleanup. Fixed-string and aggregate helpers cover record/array/list
fields and elements, module globals, parameters, and returns represented in the
current harness.

Mixed string/numeric concatenation uses `buchar_cast_i64_to_str` or
`buchar_cast_f64_to_str` before the representation-neutral string-view concat
path. Runtime-sized dynamic-array extents are carried into allocation/resize
lowering rather than requiring compile-time constants.

Core runtime helpers remain in BUCLE infrastructure. BUCHAR-specific runtime
materialization belongs in this file, not in generic LLVM runtime code.
