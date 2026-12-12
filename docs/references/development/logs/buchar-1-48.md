<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-48 - function signatures are typed before any function body

**Commit:** `44173d5b` (2026-10-07)

`f, k = helper(3);` inside a `def` that precedes `helper`, and a function
unpacking its own recursive call, failed with *tuple unpack declaration
requires a tuple value*. Found by `BUCHAR/BENCHMARK-1`. Gates: DG-1-48-A
(scope: signatures before bodies) and DG-1-48-B (a call still ahead of its
callee is rejected), both resolved by the maintainer and recorded in
`docs/languages/buchar/design_visions_and_plans.md`.

## Cause

`resolve_types` was one postorder walk. A function's body was typed before its
own `Function` type was assembled, and before the type of any later function,
so `set_type_from_callee_return_type` typed such a call `error`.
`fixup_recursive_call_types` repaired the call node afterwards, but nothing
already typed from it. The defect was wider than the queue entry: beside the
unpack error it was silent. `let f := helper(3)` with a later `float`
`helper` printed `6` for `7.5`, and `let h := half_sum(n - 1)` in a recursive
`float` function printed `0.5` for `1.5` - `error` reached lowering and was read
as `i64`. A top-level `let x := later(3)` reached LLVM and failed IR
verification, an SG1 violation.

## Fix

* **Core traversal option** `deferChildFieldsUntilAfterWalk`, the sibling of
  `deferChildFieldsUntilAfterProcess`: a matching node's named child fields are
  queued, its rules run, and the queue is walked after the walk from the root,
  first queued first, each entry under its original scope. Loaded in
  `src/compiler/sem/package.cpp`, validated in `validator.cpp` (postorder only;
  a node type may not sit in both lists), walked in `interpreter.cpp`, and
  generated in `src/gen/emit_sem_passes.cpp`. A pass without the option emits
  byte-identical code, so PASCALLI and BUBAS products are unchanged.
* **`buchar_sem.json`**: `resolve_types` lists `DefFunctionDeclASTNode.BODY`
  under it, so every signature - and every top-level declaration it depends on -
  is typed in source order before any body. `check_function_returns` and the
  function arm of `check_frame_storage` read a typed body and moved to
  `fixup_recursive_call_types`.
* **`hook_buchar_reject_call_before_definition`** in the `call_type` rule
  reports a call to an in-file, non-imported function whose signature is not
  yet assembled - now only a call in top-level code, or earlier in an enclosing
  body, ahead of the callee's definition. `hook_buchar_fixup_call_return_type`
  stays, repairing that call's type so later checks do not cascade.

## Coverage

* `t1177_tuple_unpack_later_and_recursive_call`: assignment and declaring
  unpacks of a later function and of self-recursive `int` and `(float, int)`
  functions.
* `t1178_inferred_binding_later_and_recursive_call`: `:=` from a later `float`
  function, a recursive `float` function, and a later `string` function.
* `t1179_call_before_definition_rejected`: a top-level call ahead of its
  callee's definition is refused at the call.

* `ai270_functions_defined_later` and `ai271_functions_defined_later`: the
  BUCHAR AI guide's *Functions defined later* section - a body calling a later
  function and unpacking its own recursive call, and the refused top-level
  call.

All five goldens were accepted under parity.

## Validation

Dev and Stable built warning-free after regeneration and `bucle submit`. The
core interpreter is shared, so every suite ran under parity. Dev: BUCHAR
compile 1251/1251 before the new cases and 10/10 for the `t117` filter after,
BUCHAR frontend 201/201, PASCALLI frontend 79/79, PASCALLI compile 264/264,
BUBAS frontend 30/30, BUBAS compile 145/145. Stable: BUCHAR compile 1254/1254,
the new cases included. BUCHAR regeneration idempotence passed. No existing
golden changed: no multi-error case reordered, and no case called a function
ahead of its definition at top level.
