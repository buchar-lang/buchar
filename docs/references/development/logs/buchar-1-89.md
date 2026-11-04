<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-89 - reading a parameterless function variable is a reference

**Commit:** `3a0a3d3a` (2026-11-04)

A function-typed variable or parameter named in value position now lowers to
the pointer its slot holds, the way a `def` name already lowered to its
address. With `type SFn = def() -> string;` and `var g: SFn = make;`,
`var h: SFn = g;` stores the reference and `h()` calls `make` once; it used to
store `make`'s result and segfault. No gate was needed.

## Cause and blast radius

`impl_buchar_lower_identifier` intercepted a function NAME in value position
and emitted `fn_addr`, but a function-typed variable fell through to core's
`impl_load_symbol_value`. Its function-variable arm ("Change 1") applies
PASCALLI's auto-call idiom to every zero-parameter function variable read in
value position. Semantics never agreed: it types a bare `g` as `def() -> string`
and refuses every use that would need the result (`print(g)` B0057,
`var s: string = g` B0002, `g + "a"` and `g == g` B0015). So no accepted
program relied on the call, and the defect was purely a lowering one.

Measured on the Dev build, hardcoded, `-O 0`, before the fix:

| Shape | Behaviour |
| --- | --- |
| `var h: SFn = g;` then `h()` | `g`'s result stored as the pointer; exit 139 |
| `def() -> int`, same shape | exit 139 |
| `h = g;` | correct pointer, one discarded call of `g` first |
| `apply_fn(g)` | correct pointer, one discarded call of `g` first |

Each discarded `string` result leaked two blocks (4 live at exit for the two
shapes together). Core's assignment and argument paths each carry their own
bypass of Change 1, but BUCHAR lowered the operand through the identifier
loader first, which is where the extra call came from. The same defect was
recorded as expected output in two existing goldens, for `def() -> void`:

- `t137_fn_var_void_reassign`: `p = print_two;` printed an extra `1` (golden
  `1 1 2`; the program calls `print_one` once and `print_two` once).
- `t138_fn_var_void_as_param`: `invoke(my_p)` printed `3` twice (golden
  `3 3`; the program calls `say` once).

## What changed

Class L (lowering), BUCHAR only.

- `languages/buchar/lowering/src/lower_ops.cpp`: `impl_buchar_lower_identifier`
  gains one arm, after the BUCHAR/1-7 cross-frame safety net and before the
  generic delegation. A `Variable` or `Parameter` whose declared type is
  `TypeKind::Function`, in any role except the assignment target and the two
  callee roles, materialises its global slot if it has one and loads the
  pointer from its slot, typed by `sem_to_bir` as the sibling `fn_addr` arm
  types a `def` name. Callee and assignment-target roles keep the generic
  path, which does not call.

Core is unchanged, so PASCALLI keeps its auto-call idiom and BUBAS is
untouched. No canonical JSON, generator input, template or runtime symbol
changed, so nothing was regenerated or submitted for this phase.

The arm also covers function types with parameters, for which Change 1
produced no value at all. A probe of `def(int) -> string` through the
initializer, assignment, argument and a returned local printed the expected
values heap-balanced at `-O 0` and `-O 2`; it is not a recorded case. So did
probes of a record (hidden-destination) result and a `void` result.

## Cases

- `t1381_fn_var_read_is_reference` (heap-balanced): a `def() -> string`
  variable through the initializer, the assignment and the argument, and a
  `def() -> int` variable through the initializer. Each `def` prints when it
  is called, so a call nobody wrote shows in stdout as well as in the heap
  census. Passed parity before its golden was written.
- `t137_fn_var_void_reassign`, `t138_fn_var_void_as_param`: goldens corrected
  to `1 2` and `3` through the parity-gated `test.py update --force`, then
  converted back to LF.

## Validation

Dev regenerated for all three languages before its first build; Dev and
Stable both built warning-free after the change. BUCHAR compile: 1813 passed,
0 failed under `--strategy parity` on Dev (before the golden corrections: 1810
passed, with t137 and t138 failing as above), and 1813 passed, 0 failed
hardcoded on Stable. BUCHAR frontend parity: 203 passed.

`--deep` hardcoded on Dev fails 27 cases, all on `expected.ll` only, with no
semantic or BIR golden moving. That drift is deferred phase `BUCHAR/9-2`'s,
not this phase's. Of the 27, only `t1323_variant_parameter_boxes_argument`
declares a function type. Its BIR matched, and its `.ll` diff consists only of
added `bucle_libm_rt` fragment material: no line removed, and no `define` or
`declare` outside that fragment added.

A top-level function variable read inside a `def` is still refused by the
1-7 safety net ("cannot be given program-lifetime storage"), as before. That
is the documented limit for a Function value, not part of this phase.
