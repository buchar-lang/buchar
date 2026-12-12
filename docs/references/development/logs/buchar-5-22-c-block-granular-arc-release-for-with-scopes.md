<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/C - block-granular ARC release for `with` scopes

**Commit:** `51d1e917` (2026-07-27)

`with` (and the bare `with:` scope — a `WithASTNode` with empty BINDINGS) frees
its ARC bindings/locals on the fall-through `::`, not at function exit.
`impl_buchar_lower_with` resolves its `with_block_scope`, pushes a cleanup frame
around bindings+body, and calls `emit_scope_releases_for` on the fall-through
exit. Every binding is an owned `let` copy-in, so per-scope release is a plain
free (no borrowed-alias hazard); the freed slot is nulled (Phase B) so the
still-standing whole-function release no-ops. for-in was deferred here (borrowed
element binding — resolved in Phase F). Tests t425 (sequential withs + code
after), t426 (with nested in a loop). BUCHAR-only, no regen.
