<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L7 partial: E7-3 + E7-4 (lowering and runtime for set types)

Seven files changed (all canonical; no sem submitted):

**`include/bucle/compiler/lowering/ops/lower_ops.hpp`** — `impl_lower_set_literal` declared.

**`src/compiler/lowering/ops/lower_ops.cpp`** — four additions:

- Include `ast_node_factory.hpp` (needed by `impl_lower_set_literal` to detect `SetElementRangeASTNode` by type name).
- `impl_load_symbol_value`: new block for `TypeKind::Set` before the general slot-load path. Set variables expose the alloca slot pointer directly as the set value (no load); for addrRole the pointer goes to `C.addr`, otherwise to `C.val`.
- `impl_emit_binary_op`: two new cases before the existing `*` case. `"in"`: offset/wordIdx/bitIdx/load/lshr/and/icmp_ne → `i1` result. Set arithmetic `+`/`*`/`-`: allocate `[W x i64]` result alloca, load-operate-store per word (or/and/and-not).
- `impl_lower_assign`: word-by-word copy for Set-typed LHS intercepts the final `store_ty` — `addrV` and `rhsV` are both word-array pointers; W loads+stores replace the scalar store.
- `impl_lower_set_literal` (new function): allocates `[W x i64]` result alloca, zeroes all words, iterates ELEMENTS sequence. `SetElementRangeASTNode` items call `pascal_set_fill_range`; plain expression items compute offset/wordIdx/bitIdx/mask and do a load-or-store inline. Children are pre-evaluated post-order; no `lowerExprCallback` call inside the function.

**`src/compiler/dyn-lower/interpreter.cpp`** — `lower_set_literal` opcode case added before the error fallthrough.

**`src/compiler/dyn-lower/validator.cpp`** — `"lower_set_literal"` added to `kExprOpcodes` whitelist.

**`src/gen/emit_lower_package.cpp`** — `lower_set_literal` case added, emitting a call to `impl_lower_set_literal` with `elementsField` from args.

**`languages/pascalli/lowering/pascalli_lower.json`** — `SetLiteralASTNode` entry added with `mode: "expr"` and `lower_set_literal` op.

**`src/compiler/backend/runtime/llvm_runtime.cpp`** — `definePascalSetFillRangeBodyIfNeeded` added: loop over `lo..hi` inclusive, computes `offset = i - base_low`, `wordIdx = offset >> 6`, `bitIdx = offset & 63`, `mask = 1 << bitIdx`, ORs mask into `words[wordIdx]`. Called from `materializeBuiltinRuntime`.

`bucle gen --language pascalli` succeeded; `bucle submit --language pascalli --what lowering` submitted. Release build clean; `run_sem.py` → OK (72 tests, no regressions).

---
