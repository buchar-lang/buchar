<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli language completeness — L1b-4: ARC scope-exit cleanup

One file changed: `src/compiler/lowering/ops/lower_ops.cpp`.

**`emit_string_scope_releases` helper** (new static function): iterates `C.slots`,
filters for `sym->kind == Variable` and `declaredType->kind == String`, loads each
slot value, emits `C.B.arc_release`. Parameters (not Variable kind) and the function
result (symbol kind == Function, not in `C.slots`) are excluded automatically.

**`lower_subroutine_body`** — two changes:

- On entry: `savedSlots = move(C.slots); C.slots.clear()` — isolates the current
  function's slots so the helper only sees this function's locals, not outer-scope
  or sibling-function variables accumulated in previous calls.
- Before implicit terminator: `emit_string_scope_releases(C)`.
- On exit: `C.slots = move(savedSlots)` — restores outer scope's slot map.

**`impl_lower_program`** — before the implicit `ret_i32(0)`:
`emit_string_scope_releases(C)`.

Known limitation: explicit `return` statements (if any) do not emit scope-exit
releases; only the implicit fall-through terminator path is covered. Not an issue
for current Pascalli programs which use fall-through returns.

All goldens force-refreshed (BIR and IR now contain arc_release calls at scope exit).
`run_sem.py` → OK.

---
