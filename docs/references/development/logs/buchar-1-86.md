<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-86 - a `let` bound to an expression is a constant

**Commit:** `fd892f15` (2026-10-21)

A `let` whose initializer is an integer expression over compile-time constants
is now a compile-time constant, as one bound to a literal already was.
`let m: int = 3 - 1; var a: array[int, m];` allocates two elements;
`let m: int = -1;` and `let m: int = 3 - 1 - 2;` are refused as a static-array
extent with `array dimension must be positive`; and
`let m: int = 0 - 1; var d: dynarray[int, m];` is refused at compile time with
`dynarray dimension must be non-negative`, instead of compiling and stopping
with "'dynarray' cannot hold -1 elements". No gate was needed.

## Cause

`hook_buchar_propagate_let_const_value` copied the initializer's `constValue`
onto the binding, and only a literal records one. `3 - 1` and `-1` (a unary
minus over a literal) had nothing to copy, so the binding was not a constant;
the extent resolvers fold their own expression, which is why
`array[int, n + 1]` over a literal-bound `n` already worked.

## What changed

All in `languages/buchar/sem/src/json_hooks.cpp`.

- When the initializer records no `constValue`, the hook folds it with
  `buchar_eval_integer_constant` - core's `evaluateIntegerConstant`, the folder
  every extent resolver uses - and records an Int `constValue` on the binding.
  A literal initializer is still copied as before, whatever its kind.
- The folded value is recorded only when both the binding's type and the
  initializer's type are integer types that can hold it. The folder computes in
  64 bits regardless of operand width, so `let a: int8 = 100; let b: int = a + a;`
  folds to 200 while the program holds -56; without the check `b` would have
  sized an extent of 200. A `uint64` binding of `0 - 1` is likewise left a
  run-time value. Found while testing the fix, not reported by the entry.
- A forward declaration of `buchar_narrow_int_range`, which the hook now calls
  ahead of its definition.

A `let` declares `SymbolKind::Variable` (the sem JSON's `"Let"` maps there), so
core lowering's Constant arm never materialises the recorded value. It reaches
lowering only through the immutable-binding proofs that already read a folded
`let` - the divisor and shift-count proofs in core `lower_ops.cpp` - which now
see more constants, as their contract describes. No core file changed, so the
phase did not enter class K.

## Cases

Both passed parity before their goldens were written.

- `t1346_let_expression_const_extent`: a `let` of `3 - 1` sizing an array; a
  `:=` `let` of `-(1 - 4)` and a `let` built from two folded ones sizing a 2-D
  array, filled and read back; a dynarray extent over a folded `let`.
- `t1347_let_expression_extent_error`: `-1` and `3 - 1 - 2` refused as array
  extents, `0 - 1` refused as a dynarray extent, and a `let` read from a `var`
  still refused as an array extent.

## Documentation

- `docs/languages/buchar/implementation_constraints.md`, *Semantics*: a folded
  value recorded on a binding must be one the program holds.
- `docs/todo.md`: the entry removed and class H left with no active member.
  `BUCHAR/1-87`'s reproducer bound its extent with `let m: int = 0 - 1`, which
  is now refused at the declaration; it is rewritten with `var`, which still
  reproduces the open defect.

The guide's sentence "A static-array extent may be any expression over
compile-time constants" was already the intended behavior and is now true; it
is unchanged.

## Validation

Dev regenerated for all three languages before the first build. Dev and
Stable builds warning-free. BUCHAR compile: 1769 passed, 0 failed under
`--strategy parity` on Dev, and 1769 passed, 0 failed hardcoded on Stable.
BUCHAR frontend parity: 201 passed. `check_diagnostic_codes.py`: 109 codes
OK. `validate_agent_docs.py` and `git diff --check` clean. No existing golden
moved. No canonical JSON or generator input changed, so nothing was submitted.
