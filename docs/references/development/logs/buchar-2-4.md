<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-4 - `rebase` and `show` convert only their own block's quantities

**Commit:** `2e6dfb18` (2026-10-13)

With two top-level `using` blocks, a `rebase` or `show` in the first converted
nothing, and one in the second also converted the first block's quantities,
refusing the program with `cannot fully convert` on one that had no rule. Inside
a `def`, a later block took the earlier blocks' quantities the same way. Each
now converts the quantities of its own block, out of that block's system.

## The mechanism

`activeDimSystemStack` and `usingInventoryStack` are pushed once per `using`
by `collect_decls` and never popped (recorded by `1-50`). The quantities reach
the inventory in `resolve_types`, when the top of the stack is the program's
last `using`, so that entry held every quantity and the others none. Lowering,
which runs after both passes, read `back()` of both stacks: the last block's
system as the source, and every quantity of the program as the inventory.
`hook_buchar_declare_rebase` and `hook_buchar_declare_show` read the system
stack during `collect_decls`, in tree order, which is right for one level of
blocks and wrong after a nested block closes.

## The fix

- `buchar_enclosing_using_scope` finds a node's block as
  `hook_buchar_require_quantity_in_using` already did: the nearest `Using`
  scope on its own scope chain, never past its `Routine`. The source system is
  that block's `system_name`.
- `buchar_conversion_inventory` keeps, of the inventory in declaration order,
  the quantities declared in the scopes from the node's parent up to that
  block: what is visible from the node and belongs to the block. Order is
  unchanged for a single block, so no existing golden moved; walking
  `Scope::names` instead would have made the shadow allocas follow an
  `unordered_map`.
- Both live in the BUCHAR semantic library and are exported through
  `json_hooks.hpp`, which lowering already includes; the semantic hooks and the
  `rebase`/`show` lowering call the same two. Both modes run the same hook and
  the same Tier-C lowering, so parity holds by construction.
- The core `sem::Context` comments on the two stacks said `back()` was the
  innermost block; they now say it is not. No core field or behaviour changed.

## Decisions taken without a gate

- **Two defects of the same cause, fixed here.** A `using` nested in another
  and closed before a `rebase` became the rebase's source (`rebase: no
  conversion rules defined for 'CGS' → 'CGS'`), and a `rebase` or `show` after a
  closed top-level block was accepted and converted with that block's system.
  Both read the same never-popped stack, so the same lookup fixes them: the
  first converts out of its enclosing block, the second is refused with
  `must be used inside a 'using' block`. Pinned by `t1270` and `t1271`.
- **No cascade after an unknown system.** A `rebase` inside `using Foo:` with
  `Foo` undeclared used to add `must be used inside a 'using' block`, because
  the failed `using` pushed nothing. It is inside one, and the `using` has
  already reported, so it now adds nothing. No golden pinned the cascade.
- **No `2-5` dependency.** The cases declare their own `SI` and `CGS`, so no
  golden names a bridge unit, and none waits for `2-5`.

## Files changed

- **Semantics:** `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/include/bucle/langs/buchar/sem/json_hooks.hpp`.
- **Lowering:** `languages/buchar/lowering/src/lower_ops.cpp`
  (`impl_buchar_lower_rebase`, `impl_buchar_lower_show`).
- **Core (comments only):** `include/bucle/compiler/sem/context.hpp`.
- **Tests:** new `tests/buchar/cases/compile/`
  `t1267_rebase_in_first_of_two_using_blocks`,
  `t1268_rebase_in_second_of_two_using_blocks`,
  `t1269_rebase_in_later_using_block_of_def`,
  `t1270_rebase_after_nested_using_block` (stdout goldens) and
  `t1271_rebase_and_show_outside_using` (`expect_error`).
- **Documentation:** `docs/languages/buchar/user/current_limits.md` loses the
  paragraph; `docs/todo.md` loses the entry; this log.
