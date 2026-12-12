<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/F - block-scoped lifetime residuals (for-in + null-init completeness)

**Commit:** `8988d479` (2026-07-27)

Closes the two follow-ups carried by 5-22/A–E and **completes BUCHAR-5/5-22** —
the block-scoped variable-lifetime contract ("every variable is valid only in
the scope where it is declared, and is freed on leaving that scope") now holds
across `if`/`else`/`while`/`for`/`for-in`/`match`/`case`/`with`/`def`, with ARC
locals freed at their own scope exit and released exactly once on every path.

- **for-in body-local per-iteration release.** `impl_buchar_lower_for_in` shares
  one sem scope between its **borrowed** element/index bindings
  (`C.slots[varSym] = elemAddr` into the iterated collection) and the body's own
  locals, so a scope release could not free the locals without corrupting the
  collection. New `LoweringContext::borrowedLocals` marks the element/index
  symbols; `release_scope_slots` skips any borrowed symbol. The for-in body then
  owns a cleanup frame like every other loop, freeing its ARC locals each
  iteration (and on break/continue via `cleanupDepth`) while the borrowed
  bindings stay intact. IR-verified (t436): the body string is
  `arc_release`+null'd inside `foreach.body`, the element has no release, the
  list is freed once at exit.
- **Hoisted null-init completeness.** 5-22/E fixed the untaken-branch /
  early-return garbage-slot crash for single-decl String/List/Set/DynArray via
  `Builder::store_null_hoisted`. This phase extends it to **grouped** ARC decls
  (`var a, b: list = …` list/string slots) and adds `Builder::memset_zero_hoisted`
  (ConstI64 + SizeOf + MemSet hoisted into the entry block) for inline
  **aggregate** locals (record/tuple/static-array owning ARC leaves), so an
  unassigned aggregate slot has null leaves and the witness-destroy walks nulls,
  not stack garbage (t435).

**Files changed.** `include/bucle/compiler/lowering/context.hpp` (`borrowedLocals`),
`include/bucle/compiler/bir/builder.hpp` + `src/compiler/bir/builder.cpp`
(`memset_zero_hoisted`), `src/compiler/lowering/ops/lower_ops.cpp` (borrowed-skip),
`languages/buchar/lowering/src/lower_ops.cpp` (grouped/aggregate null-init +
for-in cleanup frame). **No generated files** (all handwritten; no regen/submit).
Tests t435 (record-in-branch), t436 (for-in body ARC + borrowed element intact).

**Validated.** Full BUCHAR compile harness dynamic==hardcoded on **dev + stable**;
regen idempotence OK (buchar/pascalli/bubas); PASCALLI sem + BUBAS compile green;
zero PASCALLI/BUBAS churn.
