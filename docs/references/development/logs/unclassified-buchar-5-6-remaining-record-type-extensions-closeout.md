<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-5-6 remaining — Record type extensions (closeout)

**Commit:** (pending, 2026-06-24)

**Summary:**

Closed out the deferred BUCHAR-5-6 record items. An audit against the tree showed
FS-6 and the constructor-checking hooks had already silently closed most of the
original list; the genuinely remaining work was field-wise `==`, an ARC-`string`
field guard, and four test/verification cases.

**Field-wise record equality (`==` / `!=`)** — the substantial item. Decision gate
DG-5-I resolved to a Tier C wrapper (mirrors `buchar_lower_call`):

- **Sem** (`json_hooks.cpp`): new `hook_buchar_record_binary_op`, added as a third
  `hook_call` to the existing `binary_operator_type` rule in `buchar_sem.json`. It
  runs after `apply_binary_operator_typing` (which leaves record operands typed
  `error`) and types `record == record` / `!=` as `bool` when both operands are the
  same record type with equality-comparable fields. Mismatched record types and
  non-comparable field types are SG1 errors caught before lowering.
- **Lowering** (Tier C, full P3/LA5 cycle): new `impl_buchar_lower_binary_op` wraps
  the generic `impl_emit_binary_op` — for record `==`/`!=` it emits a field-by-field
  compare chain (recursing into nested records; `fcmp` for real/quantity, `icmp` for
  int/bool) AND-reduced to `i1`; everything else forwards unchanged. Wired across all
  four sites: opcode declared in `buchar_lower.json` `tierCOpcodes`, `BinaryOpASTNode`
  remapped to it, dynamic dispatcher in `dynamic_lowerer.cpp`, hardcoded emitter in
  `emit_lower_package.cpp` (`emit_lower_step_body_buchar`). Regenerated + submitted.

**ARC `string` field rejection** — guard in `hook_buchar_resolve_type_decl`: dynamic
`string` (heap, refcounted) record fields are an SG1 error (record copy is trivial
bulk MemCopy with no per-field ARC retain/release → double-free + leak); inline
`string[N]` fixed fields stay legal.

**Tests added** (all hardcoded == dynamic): `t239_record_string_field_error`,
`t240_record_dim_field` (verified `dim`-typed fields resolve as `PhysicalQuantity`
and print with units), `t241_record_type_mismatch` (the check already existed),
`t242_record_equality`, `t243_record_array_member_assign`. Constructor type-mismatch
and `arr[i].field = v` were found already working (the latter covered by `t233` for
fixed strings; `t243` adds numeric coverage).

**Validated:** dev release build; `run_compile.py` 226/226 OK; PASCALLI `run_sem.py`
OK; `check_regen_idempotence.py` idempotent for all three languages with dev/stable
equivalence (buchar 59 files match). **Remaining risk:** record `==` field types are
restricted to numeric/bool/quantity/nested-record by design; fixed-string and array
fields are not yet comparable (sem-rejected, not silently miscompiled).
