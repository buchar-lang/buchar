<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-47 - a `dynarray` stored into a tuple or record field is copied in

**Commit:** `89dff2e9` (2026-10-07)

`return r, 1` from a function returning `tuple[dynarray[int, 1], int]` handed
the caller freed memory: in an `--emit exe` build `a[0]` printed a pointer.
The `-O 0` IR showed the tuple literal storing `r`'s pointer with no retain and
the scope exit then releasing `r`. A `string` in the same position was stored
through `bucle_arc_retain`.

## The mechanism, and how wide it was

Every aggregate element store - tuple literal element, record-constructor
field default, record-constructor argument - passes its value through
`copyin_arc_decl_value`, which moves an owned rvalue and copies in a borrowed
one. Its list of copy-in kinds named `String`, `List`, `HashSet`, `HashMap`,
both sparse kinds and `Resource`, and not `DynArray`, so a borrowed `dynarray`
passed through as a bare pointer. Declarations never noticed: they route a
`dynarray` through `impl_dynarray_value_from_init` before reaching the helper,
which is what its header comment said and why the omission looked deliberate.

The defect was therefore not the return. Probing the sibling shapes before
choosing the fix site found three more wrong answers with the same cause:

- `var t: tuple[dynarray[int, 1], int] = (q, 3);` aliased `q`, so writing
  `q[0]` afterwards rewrote the tuple's element;
- `Box(d = q, n = 6)` aliased `q` the same way;
- `return p, 4` over a parameter aliased the caller's array.

Each also over-released one block, which `--heaptrc` names. `list.append(q)`
was already correct; it copies in through the collection runtime.

## The fix

`DynArray` joins `copyin_arc_decl_value`'s kind list and clones through
`buchar_dynarray_clone`, the function `clone_own_collection` already uses for
the same kind. It is the `1-39` shape: a kind present on the release side and
missing from one list that takes ownership.

Before adding it every caller was audited for a `dynarray` that had already
been cloned, which would now be cloned twice and leak one copy. None exists:
the local and grouped declaration arms, the module-global deferred init and the
static-array literal arms all divert `DynArray` before the call, so the only
`DynArray` arrivals are the three aggregate arms above.

The fix is semantic, not an optimisation. `return r, 1` over a local now
deep-clones `r` into the tuple and releases `r`, where a bare `return r` moves
it. A move for a local that dies at the `return` is possible but is a separate
change to the return path.

## Files changed

- `languages/buchar/lowering/src/lower_ops.cpp` - the `DynArray` arm in
  `copyin_arc_decl_value` and its header comment.
- `tests/buchar/cases/compile/t1176_tuple_record_dynarray_element/` - new:
  `main.bu`, `expected.stdout.txt`, `expect_heap_balance`. Five shapes - tuple
  return, record return, tuple and record bound over a variable, tuple return
  over a parameter.
- `docs/todo.md` - the `1-47` entry removed; class L and the defect plan's wave
  1 updated.
- `docs/references/development/logs/buchar-1-47.md` - this log.

## Generated files regenerated

`bucle gen` for `buchar`, `pascalli` and `bubas` before the first Dev build, as
the policy requires; the change touches handwritten Tier-C lowering only, so no
generated product differs because of it. `out/docs/phase_index.md`.

## Validated

- The five reproductions - `defects/a` and four sibling shapes - at `-O 0`
  and `-O 2` under `--heaptrc`: right values, census balanced, no
  over-release. The unfixed Stable tree on `t1176` printed a pointer in two
  lines, aliased in three, and reported five over-releases.
- `test.py update buchar compile --case t1176_tuple_record_dynarray_element
  --write-missing --build dev`: golden written through the parity gate.
- `test.py run buchar compile --strategy parity --jobs auto --build dev`:
  1252 passed, 0 failed.
- Stable rebuilt; `t1176` and every `tuple` case under parity on
  `--build stable`: 30 passed, 0 failed.
- Dev rebuilt with no warning; `validate_agent_docs.py` and
  `git diff --check` clean.

No PASCALLI or BUBAS run is owed: the change is in BUCHAR's Tier-C lowering,
which no other language's lowering reaches.

## Remaining risk

- A `dynarray` returned inside a tuple is now deep-copied once per return. That
  is correct, and costs O(n) where a bare `return r` costs nothing.
- `benchmarks/cross_language/chudnovsky/pi.bu` and its `README.md` still say a
  `dynarray` in a returned tuple is not reliable. It now is, but `split` still
  needs the `ref` form until `1-48`, and the benchmark's prose was left to the
  phase that next changes it.
