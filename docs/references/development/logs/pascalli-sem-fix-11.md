<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-11 - `Insert` and `Delete` accept any string as their target

**Commit:** `3320f5f2` (2026-11-11)

**Kind:** fix

`Insert` stores into its second argument and `Delete` into its first, but
semantics checked only that each was a string. A target that stores nothing
compiled and ran with no diagnostic, in Dev and Stable alike, hardcoded and
dynamic, at `-O 0` and `-O 2`, and the store was lost. Each is now refused: a
`const` parameter as an assignment to it is, with `cannot assign to 'const'
parameter '<name>'` at its name, and every other target as `Read` refuses its
argument, with `Insert requires a variable argument` or `Delete requires a
variable argument` at the argument:

| Target | Before | Now |
| --- | --- | --- |
| `t` of `const t: string`; `k.s`, `k.a[1]` of `const k: THolder`; `a[2]` of `const a: TArr` | accepted; the store reached the callee's copy | `cannot assign to 'const' parameter`, at `t`, `k`, `a` |
| a literal `'lit'`, a constant `c`, a function's result `F`, an expression `s + s` | accepted; the store was lost | `requires a variable argument`, at the argument |
| a variable, its field or element, a `var` parameter and its field or element, a value parameter | accepted | unchanged |
| `q^.s`, `q^.a[2]` of `const q: PHolder`, `k.p^` of `const k: THolder` | accepted | unchanged: the pointee is no part of the parameter |
| a target that is not a string, `Delete(n, 1, 1)` of an integer | refused: `string builtin requires a string argument` | unchanged, and reported once |

## How

- **The string-builtin check tests the target** (PASCALLI
  `hook_validate_fixed_string_call`, `languages/pascalli/sem/src/json_hooks.cpp`).
  After the argument kinds, a string target of `Insert` or `Delete` that
  `is_assignable_reference` rejects is reported at the argument. That predicate
  is the one `Read` uses: a mutable variable or parameter, an element or field
  of one, or a pointer's target. A `const` parameter's symbol is immutable, so
  a chain rooted in one is refused unless it crosses a `^`.
- **A `const` parameter is named.** `const_parameter_root` follows the
  target's field and element links to its root name, as core's
  `validate_assignment_lhs` does, and stops at a `^`. A root whose `paramMode`
  is `Const` is reported there with the assignment's wording, chosen at the
  maintainer's review; any other refused target keeps the `Read` wording.
- **Only a string target is tested**, so a target of the wrong kind keeps its
  one existing diagnostic.
- The hook is handwritten language source, compiled into both trees and run by
  both modes; no canonical JSON, generated product or core file changed.

## Files changed

- `languages/pascalli/sem/src/json_hooks.cpp`: the target check and
  `const_parameter_root`.
- `tests/pascalli/cases/compile/string_insert_delete_target_error`: new
  `expect_error` case covering every refused form in the table, each reported
  once, with its wording and position.
- `tests/pascalli/cases/compile/string_insert_delete_target_balanced`: new
  heap-balanced case. Every accepted target receives its store, a value
  parameter's copy is changed alone, and a store through a `const`
  parameter's pointer reaches the caller.

No feature catalogue entry changes: none covers `Insert` and `Delete`, and the
fix refuses only code that never had a meaning.

## Generated files regenerated

- `bucle gen` for BUCHAR, PASCALLI and BUBAS before the first Dev build.
  Nothing to submit: no canonical input changed, and the idempotence run's
  Dev/Stable equivalence confirms the trees agree.

## Validated

- Dev and Stable builds: no warning.
- Before the change, every refused form compiled and ran on Stable in both
  modes. After it, each reports the same 11 diagnostics in hardcoded and
  dynamic mode at `-O 0` and `-O 2`, and the accepted forms print the same
  output in all four with `--heaptrc` balanced (18 allocations, 18 frees).
- `test.py diagnose --build dev`: all six suites under `--strategy parity`
  and regeneration idempotence pass, with Dev/Stable equivalence for all
  three languages - PASCALLI frontend 92 and compile 376, BUBAS frontend 32
  and compile 150, BUCHAR frontend 203 and compile 1850.
- After the wording change, only the error case's `expected.error.txt` moved;
  its semantic, BIR and LLVM goldens are unchanged. The same diagnostics again
  in both modes at `-O 0` and `-O 2`.
- PASCALLI compile `--strategy parity --deep` on Dev: 376 passed; PASCALLI
  frontend 92. The only goldens written are the two new cases'; no existing
  golden moved.
- `--strategy parity` on Stable: PASCALLI compile 376, PASCALLI frontend 92.
  No failure.

## Remaining risk

- **`Read` still words a `const` parameter generically.** `Read(limit)` of
  `const limit: integer` reports `Read requires a variable argument`, where
  `Insert` and `Delete` now report `cannot assign to 'const' parameter`.
  Changing it moves the `read_const_parameter_error` golden, which this phase
  left alone.
