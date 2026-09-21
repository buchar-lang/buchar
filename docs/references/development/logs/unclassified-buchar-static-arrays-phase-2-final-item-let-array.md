<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR static arrays — Phase 2 final item: `let` array element-assignment immutability

**Commit:** pending

Implemented the last remaining Phase 2 item: rejecting `a[0] = x;` /
`a[0] += x;` when `a` is a `let`-bound `StaticArray`. Per the user's explicit
architectural choice at the decision gate (Option: "BUCHAR sem hook on
`AssignmentASTNode`/`AugAssignASTNode`"), the check lives entirely in BUCHAR's
sem layer rather than in core's `impl_lower_assign` — keeping the
`StaticArray`/`"OBJECT"`-shaped assumption out of BUCLE core per LA1.

New hook `hook_buchar_check_subscript_assignment_target` in
`languages/buchar/sem/src/json_hooks.cpp` (+ declaration in `json_hooks.hpp`):
reads the assignment's `TARGET`; if it is a `SubscriptASTNode`, resolves its
`OBJECT` symbol and reports `"assignment to element of immutable array '<name>'"`
via `s.sem.errors.push_back(...)` when the symbol is non-mutable and its
declared type is `TypeKind::StaticArray`. Registered as a `SemStateHook` for
`"buchar"`.

Two new `resolve_types` rules — `assignment_immutable_array_check` (on
`AssignmentASTNode`) and `aug_assignment_immutable_array_check` (on
`AugAssignASTNode`) — both calling the hook via `hook_call`. Wired into all
three sem driver representations (the three-site rule for BUCHAR sem rules):

| Site | Change |
|---|---|
| `languages/buchar/sem/buchar_sem.json` | Added the two rule objects to `resolve_types`, after `subscript_type` |
| `languages/buchar/sem/src/passes.cpp` (+ `out/generated` copy) | Added `nmatch(node, "AssignmentASTNode"/"AugAssignASTNode")` cases calling the hook — hardcoded driver |
| `languages/buchar/sem/src/package.cpp` (+ `out/generated` copy) | Added matching programmatic `SemanticRule`/`SemanticInstruction` blocks — used by `interpretSemanticPackage` |

(`package.raw` — the minified-JSON snapshot embedded in `package.cpp` — was
inspected and confirmed to already lack even the prior session's
`member_expr_type` rule; it is not consulted by `interpretSemanticPackage` /
`executeSemanticPassOrder`, only by legacy `invoke_hook`-style hooks and the
lowering validator's `tierCOpcodes` lookup, so it was correctly left untouched.)

**Validation:**
- `buchar.exe compile tests/buchar/sem/t69_static_array_let_immutable/main.bu`
  and `bucle.exe compile --mode dynamic --language buchar ...` both report the
  identical diagnostic `"...:2:4: error: assignment to element of immutable
  array 'a'"` at `a[0] = 99;` (parity confirmed, P6/LA6).
- Scratch smoke tests confirmed: `var` arrays still allow element assignment
  (no false positive), and `let` array `+=` (`AugAssignASTNode`) is rejected
  identically in both pipelines.
- `python tests/harness/python/run_sem.py` — OK (no regressions).
- `python tests/buchar/harness/run_compile.py` — 60/60 OK (no regressions).

**Remaining risk:** `t69_static_array_let_immutable` remains a documented
`harness.skip` placeholder — the harness has no expected-compile-error path,
so it is not part of the automated suite; the diagnostic was verified manually
in both pipelines as described above.

---
