<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-61 - a `return` releases the temporaries of every statement it leaves

**Commit:** `dfcdc7af` (2026-10-11)

Before this phase, `def first() -> string: for x in mk(): var r: string = x;
return r; :: return ""; ::`, with `mk()` returning a two-string `list`, leaked
the list, its buffer and both strings on every call. The same loop left by
`break` was balanced. The list is an ARC temporary of the `for` statement's
frame. A `return` drained only its own innermost frame in place
(`emit_arc_temp_frame_drain_in_place`, `BUCHAR/1-22`). The engine pops the
enclosing statement's frame only after the `ret`, when nothing more can be
emitted, so that frame's values were dropped. Found by `BUCHAR/1-58`.

The fix exposed `BUCHAR/1-62` on every call. `for x in mk(): return x;` used to
leak the list, and the leak kept the returned string alive. Once the list was
released before the `ret`, the caller read a freed string, because the `return`
arm moved `x` out without a retain. A global or local source had already
behaved this way: one release of an already freed block under `--heaptrc`.

At the maintainer's request the phase also extends the reserved-constant rule.
`let e` and `var pi` were already refused. A `for` element, a `for ... at`
index and a `case type` binder named `e`, `pi` or `I` were accepted, and inside
their bodies `e` no longer meant Euler's number. The `1-61` reproduction itself
used `for e in mk()`.

## Decision

**Scope, the maintainer's:** `1-62` is fixed in this phase rather than on its
own branch, and its `todo.md` entry is closed with this log. The maintainer
chose option A:

- **A:** a `for` element or index is borrowed, so `return x` hands the caller
  a copy. This is how `r.field`, `a[i]` and a global are already returned.
- Rejected: B, a compile error for any `return` inside a `for`. It rejects 80
  `return`s in 9 files, 64 of them solver exits in `stdlib/math/sparse.bu`,
  and leaves `while` open.
- Rejected: C, a compile error inside a `for` over a collection only. It
  rejects 9 sites, one of them in `stdlib/io/plot/canvas.bu`.
- Rejected: D, a compile error for `return` of the loop variable itself.

## What changed

- **Core lowering** (`src/compiler/lowering/ops/lower_ops.cpp`,
  `include/bucle/compiler/lowering/ops/lower_ops.hpp`): new
  `emit_arc_temp_frames_release_on_exit`. It releases what every frame on the
  stack still owns, innermost first, and clears or pops none of them, because
  each frame still owns its values on the paths that do not return. Nothing
  outside BUCHAR calls it, so PASCALLI and BUBAS emit the same IR as before.
- **BUCHAR lowering** (`languages/buchar/lowering/src/lower_ops.cpp`):
  - `impl_buchar_lower_return` calls the new helper after its own in-place
    drain, on every `return <expr>` path and on a bare `return`.
  - The `def` lowering moves the caller's `arcTempFrames` and
    `arcAggregateTempFrames` aside for the body and restores them afterwards,
    the way it already handles `heldLoopSources`. Without this, a `return`
    would release values that belong to the enclosing function's frames.
  - `1-62`: the `return` arm's `isMovableLocal` excludes a symbol in
    `C.borrowedLocals`. A `for` element or index then takes the existing
    borrowed path, `owned_copy_of_return`: a retain for a string, the per-type
    copy-in for an aggregate.
  - Both lowering modes reach the same op, so parity holds by construction.
- **BUCHAR semantics** (`languages/buchar/sem/src/json_hooks.cpp`):
  `validate_reserved_names_walk` now applies the `let`/`var` check to
  `ForASTNode` `NAME`, each `INDICES` item, and `TypeCaseItemASTNode` `NAME`.
  The diagnostic is the existing one: *'e' is a reserved builtin constant and
  cannot be redeclared*. A `with` binding is a `LetValueDeclASTNode` and was
  already covered.
- **Sources that used `e` as a loop variable** were renamed to `v` (tests) or
  `j` (example). The new name has the same width, so no diagnostic column
  moved. The cases are `t436`, `t1218`, `t1225`, `t1237` and `t1238`, plus
  `examples/buchar/symbolic/02_taylor_series`. `t1238`'s error golden echoes
  the renamed source line; that line is the only change in it.

## Files changed

- `src/compiler/lowering/ops/lower_ops.cpp`,
  `include/bucle/compiler/lowering/ops/lower_ops.hpp`
- `languages/buchar/lowering/src/lower_ops.cpp`
- `languages/buchar/sem/src/json_hooks.cpp`
- `tests/buchar/cases/compile/t1239_return_from_rvalue_for/` (new,
  `expect_heap_balance`). For `1-61` it covers a `return` from the body, from
  a nested loop over a second rvalue, from inside a `match`, a scalar result,
  a bare `return`, and the loop left normally and by `break`. Before the
  `1-61` fix those paths leaked 42 of 73 blocks. For `1-62` it covers
  `return x` of the element over an rvalue, a global, a local, a `ref` loop
  and a `list` of records. With the `1-61` fix alone those paths
  over-released 5 blocks.
- `t1218_borrow_holds_reference` returns its loop element directly again. The
  copy through a local was the `1-62` workaround.
- `tests/buchar/cases/compile/ai283_reserved_constant_names/` (new
  compile-error guide case, three regions: `let`, `for`, `case type`)
- `tests/buchar/cases/compile/t436_forin_body_arc/main.bu`, `t1218_*/main.bu`,
  `t1225_*/main.bu`, `t1237_*/main.bu`, `t1238_*/main.bu` and
  `t1238_*/expected.error.txt`
- `examples/buchar/symbolic/02_taylor_series/main.bu`
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md`; regenerated
  `docs/languages/buchar/overview/buchar_ai_guide.md` and
  `docs/languages/buchar/examples/symbolic/02_taylor_series.md`
- `docs/languages/buchar/language_contract.md` (section 2: no declaration may
  take a predefined constant's name)
- `docs/languages/buchar/implementation_constraints.md` (*Lowering and ARC*: a
  `return` releases every frame, so a function body owns the whole stack)
- `docs/todo.md`: `1-61` and `1-62` closed, and `1-71` to `1-73` added

## Validated

- Generated products regenerated for `buchar`, `pascalli` and `bubas`, then
  `build-llvm-mingw-release-dev` and `build-llvm-mingw-release-stable` built
  clean, before and after the `1-62` change.
- Dev, parity, with `1-62` in: BUCHAR compile 1331 passed, 0 failed; BUCHAR
  frontend 201 passed.
- Dev, parity, before the `1-62` change: PASCALLI compile 271 passed; BUBAS
  compile 145 passed. The `1-62` change is BUCHAR lowering only and was not
  rerun on them.
- Stable, parity: `t1239`, `ai283`, `t429`, `t436`, `t1218`, `t1225`, `t1237`
  and `t1238`, 8 passed.
- `--heaptrc` reproductions, hardcoded mode, `-O 0` and `-O 2`: `t1239` frees
  107 of 107 blocks. The `1-58` reproductions `ret_only.bu`, `r1.bu` and
  `r2.bu`, with their loop variable renamed, free 6 of 6 each, with no
  over-release.
- `python tests/docs/render_snippet_docs.py` regenerated the guide and the
  example page. `python tests/docs/validate_agent_docs.py` reports one error:
  `buchar-1-54.md` still reads `pending` although its commit `1e5f2be2` exists.
  The maintainer records that hash in a DOCS commit, so this phase leaves it
  alone.

## Remaining risk

- **A future site that lowers a function body inside another's lowering** must
  move the frame stack aside the way the `def` lowering does. The rule is in
  `implementation_constraints.md`. The only such site today is the `def`
  lowering: a nested `def` is refused before lowering, and semantics refuses
  a `return` anywhere else, including a module's `initialization` section
  (*a 'return' statement is only valid inside a function*).
- **Frame contents are assumed to dominate the `return`.** A statement frame
  holds what that statement's header produced before its body, so this holds
  for every construct in the suite. A future statement that registers a
  temporary on a branch inside its own body, and keeps it in its statement
  frame, would break the assumption. The engine's own pop at that statement's
  exit makes the same assumption.
- Found and recorded, not fixed: `1-71` (a parameter or symbolic binder may
  take a reserved name), `1-72` (an inner declaration may hide an outer local,
  against the maintainer's no-masking rule), `1-73` (a bare bracket literal is
  not iterable).
