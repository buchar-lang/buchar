<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-39 - a bracket element of an inferred tuple is built, and a grouped declaration claims its literals

**Commit:** `596953d6` (2026-11-07)

`let (u, k) := ([1, 2], 7);` bound `k`, but `print(u[1])` printed nothing
and `let z := u[1]; print(z);` printed an address. The entry called `u` a
static array. No annotation names its type, though, so `:=` infers it, and
DG-1-10-B already settles that inference: a bracket literal under `:=` is a
nested `list`. The defect was that a tuple literal never applied the rule to
its elements. Probing the same gap turned up three neighbours, all fixed
here: a grouped declaration claimed only `list` literals, a tuple claim
accepted a bracket literal in a scalar element, and an unpack of a bare
bracket literal was not judged.

## Cause

A bracket literal has no self-type: the slot it fills types it. A tuple
literal's own hook typed each element from `resolvedType`, and a bracket
element has none there, so it became `error` and nothing reported it.
`([1, 2], 7)` was a `tuple[error, int]`, every read of `u` either printed
nothing (`print` drops an `error` operand) or read stack bytes, and a tuple
bound with `let t := ...` carried the same type into its unpack. Every tuple
literal also got a fresh, uninterned type, so the leaves of
`[(1, 2), (3, 4)]` never unified.

An annotated tuple was correct. Its claim,
`buchar_propagate_tuple_literal_expected_type`, types every bracket element,
so a call result and a bound `tuple[array[int, 2], int]` already worked. The
grouped declaration `var a, b: T = x, y;` is the exception: it claimed only
`list` literals, not the tuple, dense, `set` and `assoc` claims a single
declaration makes.

Measured on the unchanged Dev compiler, hardcoded and dynamic at `-O 0`, all
heap-balanced:

| Probe | Result |
| --- | --- |
| `let (u, k) := ([1, 2], 7);`, print `u[0], u[1]`, then `z := u[1]` | nothing, then an address |
| `let (us, ks) := (["abc", "defg"], 5);`, print `us[0], us[1]` | nothing |
| `let t := ([5, 6], 1); let (tu, tk) := t;` | nothing |
| `let (a, b) := (1, [9, 10]);`, print `a, b[0], b[1]` | `1` and two blanks |
| `let ps := [(1, 2), (3, 4)];` | refused, B0008 |
| `print(([1, 2], 3));` | B0057 naming `tuple[error, int]` |
| `var bad: tuple[int, int] = ([1, 2], 3);` | accepted, an address in `bad` |
| `let (c, d) := [1, 2];`, `x, y = [1, 2];` | accepted, nothing judged |
| grouped `tuple[array[int, 2], int]` / `tuple[array[string, 2], int]` | addresses |
| grouped `dynarray[int, 1] = [1, 2], [3]` | accepted, length 1 |
| grouped `array[int, 2] = [7, 8, 9], [10, 11]` | accepted, never counted |
| grouped `set[int] = [1, 1], [2]` | refused, B0007 naming `set` |

`let (cu, ck) := mk();` with `mk() -> tuple[array[int, 2], int]` and a typed
`var t: tuple[array[int, 2], int]` were correct before and are unchanged.

## What changed

Class H (semantics), all in `languages/buchar/sem/src/json_hooks.cpp`.

- `buchar_infer_tuple_literal_type` infers a tuple literal where `:=`
  infers: each bracket element through `buchar_infer_array_literal_type`
  (DG-1-10-B, with its B0008 diagnostics), each nested tuple literal
  recursively, and the tuple retyped through `ensureTupleType`. It is called
  by the `:=` declaration, by an unannotated declaring unpack, and by
  `buchar_infer_array_literal_type` for a tuple leaf, so
  `[(1, 2), (3, 4)]` unifies on one interned type. A position with an
  expected type never reaches it; its claim owns the literal.
- `buchar_propagate_tuple_literal_expected_type` refuses a bracket literal in
  an element no bracket literal builds through
  `buchar_reject_unclaimed_array_literal` (B0007).
- `hook_buchar_resolve_grouped_value_types` claims through the tuple claim and
  `buchar_propagate_bracket_literal_expected_type`, the claims a single
  declaration makes, before the existing refusal.
- `hook_buchar_resolve_tuple_unpack_types` refuses an untyped bracket literal
  value through `buchar_reject_untyped_bracket_literal` (B0007, 8-4) instead of
  returning without a judgement.
- `implementation_constraints.md` states the inference and grouped-claim
  rule; the B0007 master names the unpack form, and its page is regenerated.

No core source, grammar, semantic or lowering JSON, runtime or generated
product changed. Both modes run the same hook bodies.

## Cases

- `t1393_tuple_unpack_bracket_element` (heap-balanced): an `int` and a
  `string` bracket element unpacked from a literal, from a bound tuple
  (inferred, reassigned, and annotated with an `array`), and from a call
  result; a literal argument, an unpack inside a loop, a nested tuple, and
  tuples inside an inferred list and a `for` range.
- `t1394_grouped_declaration_bracket_literals` (heap-balanced): grouped
  declarations of a tuple with an `int` and a `string` array element, and of
  `array`, `dynarray`, `set`, `list`, `assoc` and `list[list[int]]`.
- `t1395_tuple_bracket_element_errors`: B0007 for a bracket literal in an
  `int` tuple element and for each unpack form of a bare literal; B0008 for
  an empty and a mixed-depth element and for tuples with no common type;
  B0005 and B0003 in a grouped declaration; B0002 for an inferred
  `tuple[list[int], int]` returned as `tuple[array[int, 2], int]`.

All three passed parity before their goldens were written. No existing golden
moved.

## Validation

Dev was regenerated for all three languages and rebuilt before its first
build. Dev and Stable warning-free after the change.

- BUCHAR compile `--strategy parity --jobs auto`, Dev: 1824 passed, 0 failed
  with the semantic change and before the new cases; 1827 passed, 0 failed with
  them.
- BUCHAR frontend `--strategy parity`, Dev: 203 passed, 0 failed.
- `test.py idempotence --language buchar --build dev`: OK.
- BUCHAR compile and frontend parity, Stable: 1827 and 203 passed, 0 failed.
- `t1393` and `t1394` by hand at `-O 2`, hardcoded and dynamic: stdout equal
  to the golden, heap balanced.
- `check_diagnostic_codes.py`, `validate_agent_docs.py`,
  `check_license_headers.py` and `git diff --check`: pass.

## Remaining risk

- **An unclaimed tuple literal outside `:=` keeps an `error` element.**
  `print(([1, 2], 3))` is refused as B0057 naming `tuple[error, int]`; a
  tuple is not printable either way, so only the wording is off. An
  expression statement of such a literal is discarded.
- **A grouped declaration's duplicated narrow-integer test** (two
  consecutive `buchar_check_narrow_int_literal` calls) predates this phase
  and is unchanged.
