<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-22/A - scaffold block-granular ARC scope-epilog (behaviour-neutral)

**Commit:** `80d280e5` (2026-07-25)

Splits the ARC scope-exit release walk so a later phase can free a single block's
locals, changing no current behaviour. Core: `emit_scope_releases` delegates to a
new `release_scope_slots(C, skipReturned, onlyScope)` with `onlyScope=nullptr`
(the original whole-function walk), and a new `emit_scope_releases_for(C, scope,
skip)` filters to the slots whose declaring sem scope == `scope`. A scope owning
no ARC slots emits nothing → byte-identical no-op (DG-5-Q Option 2 — no gating
flag). `LoweringContext` gains a `cleanupStack` of `{sem::Scope*, isLoop}` frames
+ push/pop helpers (scaffold only; nothing pushes yet). Zero golden churn on all
three languages. Also recorded the 5-22 plan and DG-5-Q in `docs/todo.md`.
