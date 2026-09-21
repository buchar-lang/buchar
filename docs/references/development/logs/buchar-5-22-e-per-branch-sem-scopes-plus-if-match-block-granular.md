<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/E - per-branch sem scopes + `if`/`match` block-granular release

**Commit:** `25c18289` (2026-07-27)

Each `if`/`else` and `match`/`case`/`else` body gets its own sem `Block` scope, so
its ARC locals live and die there and are invisible to sibling branches.

- **New generic core-sem op `create_child_block_scope(childField)`** — creates a
  Block scope **owned by a child node** (`create_scope` can only own
  `currentNode`) and pre-registers its `owningScope` so every
  build-scopes/collect-decls/resolve-names walk descends into the child under it.
  Five sites: `sem_ops.{hpp,cpp}`, `validator.cpp` whitelist, `interpreter.cpp`
  (dynamic), `emit_sem_passes.cpp` (generator). Language-neutral (LA1).
- `buchar_sem.json`: `if_block_scope` → THEN_BODY/ELSE_BODY, `match_block_scope`
  → OTHERWISE, new `match_case_block_scope` rule (`CaseItemASTNode` → BODY); the
  whole-construct if/match scope is kept as an **empty parent** (DG approved). No
  `buchar_control_panel.cpp` change (rules live in the existing build-scopes
  pass) and no new hook. Regen + submit (59 files).
- Lowering: `impl_lower_if` frames THEN/ELSE, `impl_lower_case` frames each arm
  BODY + OTHERWISE (empty arm → empty-frame no-op). Visibility falls out free — a
  then-local is unknown in `else`, a case-1 local unknown in case-2.
- **Untaken-branch / early-return crash (pre-existing, surfaced here):** the
  whole-function release walks both branches' slots, but an untaken branch never
  ran its initializer → hoisted slot held stack garbage → `arc_release(garbage)`.
  Fixed with the "null-init uninit" invariant done **hoisted** — new
  `Builder::store_null_hoisted` (PtrNull+Store into the entry block) on the
  String/List/HashSet/DynArray decl paths.

Tests t430–t434 (per-branch/arm release + cross-branch/arm visibility errors).
Full harness dynamic==hardcoded on dev+stable; regen idempotence + dev==stable OK;
PASCALLI sem + BUBAS compile green (zero churn). (Grammar note: the correct
if/else form is `if C: body :: else: body ::` — two `::`.)
