<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11c G7 — Inline member access on an aggregate call temporary

**Commit:** (pending, 2026-07-13)

Completes the record ergonomics G1/G1b opened up: `print(make().x)` — a `.field`
directly on a by-value record returned from a call — now works, in-file and
cross-module, both pipelines.

- **Root cause:** `impl_buchar_lower_member_expr`
  (`languages/buchar/lowering/src/lower_ops.cpp`) resolved the record object's base
  pointer from a variable slot or `C.addr`; a call result is an aggregate **rvalue**
  exposed only as a struct SSA value (`C.val`), with no address, so `structPtr`
  stayed `kNoValue` and the access silently produced nothing.
- **Fix:** when the object has no address but a `C.val`, spill it to a temp alloca
  (`store` the struct value), then GEP the field as usual. The spill fires only for
  the address-less rvalue case — a named record variable still uses its slot, so
  ordinary `obj.field` is unchanged.
- **Scoping:** array subscript on a call temp (`triple()[0]`) already worked (static
  arrays decay to a pointer, so the call result *is* the base pointer); tuple
  `[]`-indexing is not a language feature at all (even on a bound var — tuples use
  unpack `a, b = t`), so `pair()[0]` is out of scope, not a gap.

**Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (member-expr spill).
**Regenerated:** no (hand-written source). **Tests:** t332 (imported record return
field access `make().x`/`make().y`, both modes). **Validated:** full BUCHAR
`run_compile.py` (both modes green), `run_sem.py`, dev **and** stable builds.
**Remaining (5-11c):** G3 (dynarray globals), G4 (PASCALLI parity), G5
(function-typed values), G6 (Vector/Matrix, blocked on 5-8).
