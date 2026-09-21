<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L5 partial: E5-2 (semantic pass)

`include/bucle/compiler/sem/ops/sem_ops.hpp`: `impl_sem_resolve_subrange_type_spec`
declared (lowField, highField).

`src/compiler/sem/ops/sem_ops.cpp`: implementation — reads LOW/HIGH `NumberASTNode.value`
via `child_field_node` + `getField("value", d)`, calls `createSubrangeType` with
`integer` base type. Mirrors `impl_sem_resolve_array_type_spec` pattern exactly.

`src/compiler/sem/interpreter.cpp`: `"resolve_subrange_type_spec"` dispatch branch added.
`src/compiler/sem/validator.cpp`: op name added to known-actions set.
`src/gen/emit_sem_passes.cpp`: codegen emitter branch added (compiled-in path).

`languages/pascalli/sem/pascalli_sem.json`: `subrange_type_specification` rule added
to `resolve_types` pass — matches `SubrangeTypeASTNode`, invokes
`resolve_subrange_type_spec` with `lowField: LOW, highField: HIGH`,
control `break_node_rules`.

Two-pass workflow required: build first (so `bucle.exe` gains the new emitter), then
gen+submit (clean — no validation error), then rebuild (new `passes.cpp` compiled in).

Validated: build clean; `run_sem.py` → OK (54 tests).

---
