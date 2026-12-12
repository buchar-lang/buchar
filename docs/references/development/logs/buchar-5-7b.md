<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-7B - `with` binding separator `,` → `;`

**Commit:** `c501149f` (2026-07-25)

The `with` binding list is sequential (a later binding sees the earlier ones), so
bindings are separated with `;` (BUCHAR's sequential-composition operator, and
each binding is a reused `let`), not `,` (reserved for co-equal/parallel item
lists). One-token grammar change in `<with_binding_list_opt>`; parser regenerated
+ submitted. t419 updated to `a := 5; b := a + 1; c := b * 2`; the comma form is
now a parse error. Full BUCHAR harness dynamic==hardcoded on dev + stable;
idempotence OK.
