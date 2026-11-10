<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-43 - a `dynarray` literal owns its static-array elements

**Commit:** `1aac7b81` (2026-11-10)

A `dynarray` literal whose element is an `array` now takes ownership of what
each element holds, in the declaration and the assignment form, hardcoded and
dynamic, at `-O 0` and `-O 2`. The fix is in core alone. No gate: the
maintainer chose option A of the scope question below.

## Cause

Core `impl_populate_dynarray_from_literal` had two arms for a static-array
element, and neither took ownership.

- **A sub-literal** (`[[s, "x"]]`) re-lowered each scalar and stored it raw
  through `impl_store_scalar`. But the outer loop had already lowered the
  sub-literal itself, and BUCHAR's `impl_buchar_lower_list_construct` builds a
  static-array literal through `store_static_array_literal` into an owned
  buffer that it publishes in `C.addr` and registers as an aggregate
  temporary. The arm ignored that buffer, which the statement drain then
  destroyed, and evaluated every element expression a second time. It also
  flattened every bracket level, so a nested element was stored at the wrong
  stride and a collection sub-literal's integers became collection pointers.
- **A named row** (`[row]`, `[hd.row]`, `[src[1]]`, `[make_row(s)]`) was
  memcpy'd with its leaves shared with the source.

The measured blast radius, every row against a balanced `array[...]` sibling:

| Element of the inner `array` | Before |
| --- | --- |
| `string`, `tuple[int, string]` | over-release |
| `list[int]` variable | stdout wrong (aliases the variable), over-release |
| record with `string` and `list` fields, `bigint` | segfault |
| `string[8]` | garbage text |
| nested `array[int, 2]` | silently reads zeros |
| nested `array[string, 2]`, a `list` sub-literal | segfault |
| `variant` | runtime error "variant holds '<invalid>'" |
| any named row with ARC leaves | over-release or segfault |

## Scope decision

Only the scalar-into-`variant` store needed language policy, because boxing is
BUCHAR's `buchar_store_variant`. The options were a core rule for every shape
core can express (A), a language callback giving core BUCHAR's static-array
store (B), or the four kinds the entry named (C). The maintainer chose A. It
then covered the variant sub-literal as well, because the sub-literal's buffer
is built by BUCHAR and core now moves it rather than rebuilding it.

## What changed

`src/compiler/lowering/ops/lower_ops.cpp` only:

- `take_copied_aggregate_leaves` is `impl_copy_aggregate`'s ownership step
  after its bulk copy, factored out: copy each leaf in for a borrowed source
  through the witness, withdraw the aggregate temporary for an owned one.
  `impl_copy_aggregate` calls it unchanged.
- The two static-array arms became one. The element is copied from its
  address, the sub-literal's own buffer or a row's storage, and handed to
  that step with `impl_source_is_borrowed_lvalue`'s answer. A sub-literal is
  therefore moved and a row copied in.
- `store_dynarray_literal_scalar` is the outer element loop's scalar rule,
  extracted verbatim: widen to `complex` or `bigint`, move or clone a
  collection, retain a `string` or `bigint`. The outer loop calls it unchanged.
  The per-scalar fallback, kept for a language whose lowering builds no
  sub-literal buffer, now stores through it, packing narrow integers.

No canonical grammar, language JSON or generator input changed, so nothing was
regenerated for the phase or submitted.

## Recorded, not fixed

- `BUCHAR/1-93`: `c = [s, 4]` into a `dynarray[variant, 2]`, a local or a
  module global, fails on first read. This is the outer element loop in the
  assignment form, which core cannot box; the declaration avoids it through
  BUCHAR's `construct_variant_dynarray_literal`.
- `BUCHAR/5-44`: semantics refuses `list[array[array[int, 2], 2]]` with
  `B0005`, while the `array` and `dynarray` forms are accepted.
- `BUCLE/VARIANT-1`, gated by DG-VARIANT-1-A: whether closed-variant boxing
  and checked unboxing move into core.

## Cases

`t1410`-`t1415`, each `expect_heap_balance`: `string` and `string[8]`,
`list`, record and tuple, `bigint`, nested arrays, `variant`. Each covers a
sub-literal and a named row in the declaration and the assignment form. All six
fail on the pre-change compiler: five segfault, and the variant case stops with
the runtime error.

## Validation

Both build trees predated the integration merge. Stable was built, all three
languages were regenerated with it, and Dev was built; Dev and Stable built
without warnings. A probe matrix of 20 shapes was run with `bucle run
--heaptrc` and the shell exit status checked, in both modes at `-O 0` and
`-O 2`. Every shape is correct and balanced except `BUCHAR/1-93`'s.

On Dev under `--strategy parity --deep`, before the new cases: BUCHAR compile
1841 passed, 0 failed; PASCALLI compile 372 passed; BUBAS compile 150 passed.
The six new cases pass parity with the heap lane. No existing golden moved:
none of the four earlier `dynarray[array[...]]` cases carries a BIR or LLVM
golden.
