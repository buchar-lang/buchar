<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-19 - reject invalid member access and add string `.len`

**Commit:** `d0c803fc` (2026-08-18)

Member resolution is now total for every expression whose object has a known,
non-error value type. Unknown members on scalars, strings, static arrays, and
other types produce a located semantic diagnostic instead of leaving a null
`resolvedType` that lowering silently drops. Objects already carrying the error
type are excluded to avoid cascades, while structural dimension-system member
forms remain outside the fallback because their object has no value type.

DG-1-19-A selected a read-only `.len` property for both ARC `string` and
fixed-capacity `string[N]`, matching the existing `list` and `set` count surface
without removing the equivalent `len(s)` builtin. Lowering reuses the existing
representation-specific string length helpers. Member-object type lookup now
prefers the semantic expression type, preserving transparent `ref[T]` behavior;
`ref[string]` therefore exposes the same `.len` surface as `string`.

**Files changed** — BUCHAR semantic member resolution and Tier-C member lowering;
the BUCHAR language contract and design rationale; `t761_string_member_len` with
stdout, semantic, BIR, and LLVM goldens; `t762_memberless_type_error` with its
ASCII-only diagnostic golden; `docs/todo.md`, this completion record, and the
generated phase index. The closed phase specification was removed.

**Generated files regenerated** — the two new case goldens and the phase index
were generated. BUCHAR generation completed two idempotence cycles, and all 66
indexed Dev products matched the Stable tree; it produced no tracked language
product delta.

**Validated** — the `clang-cl-release (buchar/dev)` release build passed. Focused
hardcoded/dynamic parity passed for the two new cases and the existing static
array, list, and set member cases; deep parity passed for `t761`. The complete
BUCHAR compile parity suite passed 728/728. BUCHAR regeneration idempotence,
documentation validation, and `git diff --check` passed. The first golden-update
attempt failed because both new top-level test programs carried a block-only
`::` terminator; the inputs were corrected, the stale error golden was replaced,
and every subsequent focused and complete run passed.

**Remaining risk** — none known within the phase scope. The full parity suite
includes qualified physical-unit/system member syntax, providing coverage that
the terminal value-member fallback does not reject structural member forms.
