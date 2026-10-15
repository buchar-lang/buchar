<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-84 - semantics admits what lowering cannot honour

**Commit:** `58722fda` (2026-10-15)

The phase absorbed `BUCHAR/1-86` and `BUCHAR/1-87`; its plan is
`buchar-1-84.spec.md` beside this log. Three defects were queued: `range`
outside a `for`, a `ref float` aliasing an `int`, and a typed tuple declaration
reading `int` bits as a `float`. Reading the last two showed one mechanism with
a wider reach, and the maintainer chose **DG-1-84-A**, option A: an aggregate's
components are compared in place. The maintainer also put the silent
`(a, b) = (b, a)` inside the phase. The gate and its rejected options are in
`docs/languages/buchar/design_visions_and_plans.md`. Probes are under
`local/playground/buchar/1-84/`.

## What changed

- **Components compared in place** (`buchar_types_compatible`,
  `languages/buchar/sem/src/json_hooks.cpp`). The predicate became a wrapper
  over `buchar_types_compatible_impl(expected, actual, inPlace)`, and every
  recursion into a referent, a tuple element, a `dynarray`/`view`/sparse
  element, a sparse-matrix element or a function parameter sets `inPlace`. In
  place, a number matches only the same domain and width, a string only the
  same kind and capacity, a variant only itself, and a number never takes a
  unit. The 1-83 special case for a `ref variant` referent became this rule
  and was removed. Before, all of these were accepted and read the bits as the
  other type: `ref whole` into `ref float`; `tuple[int, int]` into
  `tuple[int, float]` by declaration, assignment and unpacking;
  `vector[int, 2]` into `vector[float, 2]`; `def(int) -> int` into
  `def(float) -> int`; and `tuple[int, string]` into
  `tuple[int, string[8]]`.
- **Unpacking types a literal by its slots** (`hook_buchar_resolve_tuple_unpack_types`).
  An annotated unpacking declaration now hands a tuple literal to
  `buchar_propagate_tuple_literal_expected_type`, as a `var` initializer does,
  so its elements are converted. An unpacking assignment builds the expected
  tuple from its targets' own types and does the same. It no longer overwrites
  each target symbol's `declaredType` with the value's element type, which had
  silently retyped `v: float` to `int` after `u, v = 8, 9`, and a `ref`
  parameter to its referent. A non-literal value is compared in place and
  refused once, naming both tuples.
- **Unpacking writes through a `ref` target** (`impl_buchar_lower_tuple_unpack`,
  `languages/buchar/lowering/src/lower_ops.cpp`). A pre-existing target's
  slot is passed through `buchar_record_slot_address`, so a `ref` target is
  written at the caller's address rather than over it. Before, `x, n = 9, 2`
  in a `def` taking `ref x: int, ref n: int` left the caller unchanged, and
  with a `ref float` the next write through `x` crashed the compiler.
- **`range` outside a `for`** (`hook_buchar_validate_call_arguments`). A
  `range` call that no `for` recorded as its integer-range source is refused
  at its name, `'range' can only be the source of a 'for' loop`, and typed
  `error`. Before, it reached core lowering's internal error.
- **A literal is no assignment target** (`hook_buchar_validate_assignment_target`).
  A target whose storage root is a literal is refused at the literal's first
  element. A tuple literal gets the hint `a, b = b, a`. Before,
  `(u, w) = (8, 9)`, `3 = u` and `[1, 2][0] = 7` lowered to nothing, with no
  diagnostic.
- **Spelling** (`buchar_type_spelling`, `buchar_report_type_mismatch`). The
  speller gained `def(...) -> T`, with `ref` and `own` parameters, so a
  `print` of a function value now names its type (`t1180`). A type mismatch
  between two types whose core keys are equal - two tuples, two function
  types - is spelled the BUCHAR way, because `'tuple' from 'tuple'` said
  nothing. Every other message keeps the core key for `BUCHAR/1-85`.

No core file changed, and no canonical JSON changed. Every change is in a hook
or op that both engines call, so dynamic and hardcoded cannot differ.

## Coverage

Each case passed parity before its golden was written:

- `t1327_tuple_unpack_widens_literal` (heap balance, `--deep`): annotated
  unpacking declarations with and without parentheses, `float`, `complex` and
  `int8` slots, an unpacking assignment into a `float`, into `ref` scalar
  parameters and into `ref` string, tuple and vector parameters, and an owned
  string element.
- `t1328_aggregate_component_not_converted`: ten refusals, one each - a `ref`
  argument and two `ref` locals, a tuple by declaration, assignment, unpacking
  from a variable and from a call, a vector, a function value and a string
  kind.
- `t1329_range_outside_for`: `range` as a value, a `print` argument, a call
  argument and inside a loop body, beside two accepted loops.
- `t1330_assignment_to_literal`: a parenthesized tuple, a number, a string, a
  bool and an indexed array literal refused; `(low) = 5` accepted.

`t1180_print_aggregate_rejected` moved one line, from `'function'` to
`'def(float) -> float'`.

The guide's `for`, parameter-mode and tuple-unpacking sections state the three
rules, using a region of each case.

## Files changed

- **Language:** `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/lowering/src/lower_ops.cpp`.
- **Tests:** `t1327`-`t1330` added; `t1180`'s `expected.error.txt`.
- **Documentation:** `buchar_ai_guide_master.md` and the rendered guide;
  `design_visions_and_plans.md` (DG-1-84-A); `implementation_constraints.md`
  (components compared in place); `docs/todo.md` (1-84, 1-86 and 1-87
  removed, 1-85 updated, classes H and L); the specification moved to
  `buchar-1-84.spec.md`; this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build. No canonical
JSON changed, and no indexed product mirrors a changed file, so nothing was
submitted. `render_snippet_docs.py` rewrote the BUCHAR guide.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`: BUCHAR compile 1488/1488, BUCHAR frontend 201/201.
- Stable, `--strategy parity`, BUCHAR compile: 1488/1488.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- `render_snippet_docs.py --check`, `validate_agent_docs.py` and
  `git diff --check`: clean.
- Before the goldens moved, the hardcoded suite failed only `t1180`, on the
  new function spelling. No existing case depended on a component being
  widened.
- PASCALLI and BUBAS were not run: no core or shared file changed. The package
  run covers them.

## Remaining risk

- A program that passed a fixed string as `ref` to a `ref string` parameter,
  or stored a narrow-integer aggregate into a wider one, is now refused. No
  case covered either shape, and the old behaviour was not measured on a
  binary before this phase. Both read another type's bytes, so a refusal is
  the rule's answer, not a regression.
- `(a, b) += (1, 2)` gets the parenthesized-tuple message, whose hint names
  the plain unpacking assignment, for which there is no augmented form.
- `ref`, `dynarray` and argument mismatches still spell types by the core's
  key (`'ref<int>'`, `'dynarray<float>[2]'`); `BUCHAR/1-85` owns that.
- The phase is wider than its specification. DG-1-84-A extended it from the
  `ref` arm to every component recursion. The maintainer added the
  parenthesized assignment target. The unpacking-assignment retyping and the
  `ref`-target write, found while testing the tuple fix, were repaired here
  because they are the same code path.
