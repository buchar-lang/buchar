<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-46 - an alias-qualified call as a whole value is typed `function`

**Commit:** `e45ecbbd` (2026-10-02)

After `import m1 as g;`, `let a: float = g.twice(1.);` was refused with
`cannot initialize 'float' from 'function'`; `:=` and an assignment failed the
same way, at any nesting depth and inside a `def`. Specification:
`buchar-1-46.spec.md`. Gates: none - the fix restores the existing
SV-FUNCTYPE contract to the node it was written for, and changes no contract.

## Cause

`g.twice(1.)` does not parse as a `CallASTNode`. It is a `MemberExprASTNode`
with `bracket_kind=()` and the arguments as its own children, and
`hook_buchar_resolve_member_expr_type` resolves it by stamping the export's
Function symbol on the member node itself, then typing the node by the
function's result. That typing was correct all along.

Four checks answer "is this value a bare function name?" by asking only whether
the value node resolved to a Function symbol. For a `CallASTNode` the symbol
lives on the callee, so the question never misfires; for the alias-qualified
call it lives on the call, and each check took the call for a reference:

* a typed `let`/`var` (`hook_buchar_propagate_name_type`) and an assignment
  (`hook_buchar_validate_assignment_type`) replaced the result type with the
  function's own type, and reported `'float' from 'function'`;
* `:=` reported `'' is a function and cannot be used as a plain value`, the name
  empty because a member node carries `member_name`, not `name`;
* a function-typed parameter's exemption in
  `buchar_validate_resolved_call_arguments` accepted `apply(g.twice(1.), 3.)`, a `float` where a function is expected,
  and the program ran and printed `6` - wrong code, not a refusal.

The spec's rows that were accepted - an operand, an argument, a `return`, a
`print` - run none of these checks; the unaliased call is a `CallASTNode`.
Nesting never mattered, so the defect as `DOCS/EXAMPLES-2` first recorded it was
narrower than the fault.

## Fix

`buchar_is_member_call` answers true for a `MemberExprASTNode` whose
`bracket_kind` is `()`, and each of the four checks excludes such a node. A
bare `g.twice` (empty `bracket_kind`) is still a function reference, so
`let h: def(float) -> float = g.twice;` and `apply(g.twice, 3.)` keep working.
The change is confined to `languages/buchar/sem/src/json_hooks.cpp`; the
hooks are shared by both modes, so no P1/P2 bridge was involved.

## Coverage

* `t1174_alias_call_binding_value`: typed `let`, `:=` and assignment of an
  alias-qualified call at top level, in a top-level `for`, and in a `def`, plus
  a bare alias reference bound to a `def` type.
* `t1175_alias_call_not_function_argument`: the call passed where a function is
  expected is refused at its position; the bare reference beside it is
  accepted.

Both goldens were accepted under parity, which also settles the spec's open
dynamic-mode question: the hooks are the same, and so is the result. The
complete BUCHAR compile suite passed under parity on Dev (1251 passed, 0
failed).

## Not done

`examples/buchar/physics/09_mars_climate_orbiter/main.bu` still imports
`navigation` and `sm_forces` unaliased; the spec left aliasing them optional.
Member access other than a call (`g.value`, `g.m[i]`) was not affected - those
paths never reach the four checks with a Function symbol.
