<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-80 - four acceptance defects the book works around

**Commit:** `7a63b630` (2026-10-15)

`DOCS/WEB-12` wrote three *BUCHAR by Example* pages around four semantic
defects. Its reproductions were not on this machine; each was reproduced
afresh under `local/playground/buchar/1-80/`. All four are in
`languages/buchar/sem/src/json_hooks.cpp`, and no other source file changed.

## The defects and their fixes

- **`for v in values:` over a `ref` collection parameter** reported `for-in
  range is not iterable`. `hook_buchar_set_for_var_int_type` reads the range's
  type through its symbol, and a `ref` parameter's symbol is declared
  `ref[T]`, which `buchar_iterable_element_type` does not iterate. The hook now
  takes the referent, as transparent dereference does for every other read.
  Lowering needed nothing: `for`, `for … at`, `for ref` and the
  structural-mutation guard all work through the `ref` over a `list`,
  `dynarray`, `string` and `assoc`.
- **A `match` naming every value still needed an `else`** to satisfy
  `must return a value on all paths`. The return walk was purely syntactic and
  required an `else` arm. It now takes the `Context`, and a `match` with no
  `else` returns on every path when every arm returns and
  `buchar_match_arms_exhaustive` holds: one `case type` arm per variant
  alternative, or `case` selectors naming every enumerator of the subject's
  own enum type. Enumerators are recognised by their `Constant` symbol's name
  and type, so a predeclared enum such as `io_status`, whose enumerators have
  no declaring node, is covered too. Any other subject still needs an `else`.
- **`range` arguments were read by nothing in semantics.** Lowering reads the
  first two, so `range(0, 10, 5)` counted every integer, `range(1, 2, 3, 4)`
  ran once, `range()` ran zero times, `range(true)` ran zero times and
  `range(2.5)` failed LLVM IR verification. `buchar_validate_range_arguments`
  now refuses anything but one or two integer bounds: `'range' expects 1 or 2
  arguments (an end, or a start and an end), got N`, placed at the third
  argument or at `range` itself, and `'range' requires integer bounds, got
  'T'` at the bound.
- **`let byte: uint8 = measured;` narrowed silently** when `measured` was a
  folded `let`. `buchar_check_narrow_int_literal` admits an in-range integer
  constant, and core's `evaluateIntegerConstant` also folds a named `let`. The
  check now declines any constant that reads a variable, constant or
  parameter (`buchar_reads_named_binding`), so the generic rule refuses it
  with `cannot initialize 'uint8' from 'int'`, as it does for a `var`. Since
  every expected-type position consults the check, declaration, assignment,
  argument and return change together. Core's folder is untouched, because
  PASCALLI's constants rely on it. A constant built from literals alone,
  `2 * 100` or `-128`, still narrows.

## The book

The three workarounds are gone:

- `rbe_07_ref_and_own`'s `scale_all` writes `for ref v in values: v *= factor;`
  instead of an index loop.
- `rbe_04_enums` names every value in both matches instead of using `else`.
- `rbe_04_variants`' `describe` returns from each arm instead of assigning a
  local and returning it.

Each program's output is unchanged. The three masters' prose follows the code,
and the enum page's Activity now asks the reader to add a value and read the
two refusals that follow; that refusal was checked. `for ref` is introduced in
chapter 7, two chapters before chapter 9 explains it, with a bullet saying what
it does.

## Coverage

Each case was parity-gated before its golden was written:

- `t1297_for_in_ref_collection_parameter` - `for`, `for … at` and `for ref`
  over `ref` parameters of four collection kinds; heap-balanced, with deep
  goldens.
- `t1298_match_on_every_value_returns` - user enums, one `case` naming two
  values, all four variant alternatives, and the whole of `io_status`;
  heap-balanced, with deep goldens.
- `t1299_match_missing_a_value_must_still_return` - one enumerator missing,
  and an `int` subject.
- `t1300_range_takes_one_or_two_integer_bounds` - three, four and zero
  arguments, and a `float` and a `bool` bound.
- `t1301_named_constant_does_not_narrow` - declaration, assignment, argument
  and return.
- `t1302_literal_constant_still_narrows` - the literal forms that still narrow,
  and the written conversion.

No test numbers were assigned in a maintainer's block, so these follow the
numbered-suite high-water mark (`t1296`).

## Found on the way

Each has a queue entry in `docs/todo.md`:

- `BUCHAR/1-83` - an `int`, `float` or `string` argument is not converted to a
  `variant` parameter, although an initializer, an assignment and `append`
  convert it, and the refusal cascades a second diagnostic. It carries a gate.
- `BUCHAR/1-84` - `range` outside a `for` reports `internal: call to 'range'
  has no resolved subprogram symbol`.

## Files changed

- **Language:** `languages/buchar/sem/src/json_hooks.cpp`.
- **Tests:** `t1297` to `t1302`; `rbe_04_enums`, `rbe_04_variants` and
  `rbe_07_ref_and_own` sources.
- **Documentation:** the three by-example masters and their rendered pages;
  `docs/todo.md`; this log.

## Generated files regenerated

`bucle gen` for all three languages before the first Dev build, as policy
requires. No canonical JSON or generator changed, so nothing was submitted.
`render_snippet_docs.py` rewrote only the three affected pages.

## Validated

- Dev and Stable built with no warnings.
- Dev, `--strategy parity`, BUCHAR compile: 1459/1460 on the full run. The one
  failure was this phase's own `t1302`, wrongly marked `expect_heap_balance`
  for a program that allocates nothing; the harness refuses such a marker. With
  the marker removed, the nine new and changed cases pass parity again, 9/9.
- Dev, `--strategy hardcoded`, BUCHAR compile before the new cases existed:
  1454/1454. This checks that the stricter narrowing and `range` rules break no
  existing case or standard-library module.
- Dev, `--strategy hardcoded --deep`: `t1297` and `t1298`, 2/2.
- Dev, `--strategy parity`, BUCHAR frontend: 201/201.
- Stable, `--strategy hardcoded`, BUCHAR compile: 1460/1460.
- `check_examples.py --build dev --filter buchar`: 46/46.
- `validate_agent_docs.py` and `git diff --check`: clean.

## Remaining risk

- `pred` and `succ` do not check the enum bounds, as the guide states, so an
  enum variable can hold a value no enumerator names. A `def` whose `match`
  names every enumerator then runs off its end and returns its result slot's
  default, such as `""` or `0`, without a word. The workaround it replaces
  returned the `else` arm's value for the same input, so nothing that worked
  got worse. A trap there would be a lowering change in class L.
- A named `let` still takes a narrow operand's width inside a binary
  operation: `small + measured` is a `uint8` when `measured` fits.
  `buchar_retype_int_constant_to` folds names as the declaration check used
  to. The queued defect named only the declaration, so this phase left the
  operator rule alone.
- PASCALLI and BUBAS suites were not run. No shared or core file changed.
