<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-18 - a long listing no longer crashes the compiler, and two folding defects

**Commit:** `f55097dd` (2026-10-16)

Specification: [buchar-3-18.spec.md](buchar-3-18.spec.md). Found by
`DOCS/WEB-15`. Three defects: a stack overflow with no diagnostic, `@init`
refusing every value that contains `pi`, and a numeric call of an `expr` whose
body calls `floor` refused with an uncoded message about program-lifetime
storage.

The overflow was wider than the specification recorded. It needed no `expr`:
an 800-element `array` literal written in source crashed the same way. A list
is a chain of `NEXT` links, and the symbolic pass's rewrite walk recursed into
each link, at about 1.3 KB of stack per element, so the 1 MB Windows default
overflowed at about 770. With that walk made iterative, the next walks -
reserved-name validation and core's `BaseASTNode::traverse` - overflowed at
about 2200, still below `@table`'s 4096-element limit.

## Decision

Two gates, resolved by the maintainer and recorded in
`docs/languages/buchar/design_visions_and_plans.md`:

- **DG-3-18-A**: every compiler executable reserves an 8 MiB stack (A), not a
  dedicated compile thread (B), every walk made iterative (C), or only the
  symbolic walk (D).
- **DG-3-18-B**: `floor` and `ceil` both join DG-3-16-C's set, and `@dimcheck`
  keeps their argument's dimension too.

The phase took class H: the admission set is in `json_hooks.cpp`.

## What changed

- **The rewrite walk** (`symbolic_pass.cpp`): `rewrite` walks a chain in a
  loop. `rewriteLink` handles one node and hands its `NEXT` child back instead
  of recursing into it. `NEXT` is the last child field of all eight chain
  node kinds, and none of the arms after the recursive call applies to a link,
  so the visit order is unchanged. Statement sites are drained last link first
  after the loop, which is the order the recursion drained them in.
- **The stack** (`CMakeLists.txt`): `bucle_add_compiler_stack` links `bucle`
  and every cut CLI with `--stack,8388608`. 2 MB was measured to pass 4096
  elements in every shape probed.
- **`@init`** (`symbolic_pass.cpp`): a folded value that still holds `pi` or
  `e` is evaluated with the doubles lowering gives them, after every binding
  is substituted. Both names are reserved (B0070), so a leaf left then is the
  constant. A refusal still quotes the exact form, so no B0106 message moves.
  `@simplify` and `@text` keep both exact.
- **`floor` and `ceil` in an `expr` body** (`json_hooks.cpp`,
  `lower_ops.cpp`, `symbolic_pass.cpp`): admitted by
  `buchar_symbolic_body_builtin`, typed by the `abs`/`norm` arm of
  `buchar_symbolic_builtin_type`, emitted by the expansion's call arm under the
  `Floor`/`Ceil` runtime names, and given the dimension-keeping rule in
  `@dimcheck`, which had treated them as opaque runtime functions.
- **The limit's own refusal** (`symbolic_pass.cpp`): an index range past
  4096 elements is now reported as B0098, the rule `@d`'s arm already
  carried. No case reached it before `t1336`, which is why it was uncoded.
- **Constraints**: `engineering_constraints.md` gains the stack budget;
  `implementation_constraints.md` names `floor` and `ceil` among the admitted
  builtins, and `@dimcheck` among the sites a further builtin joins.

## Files changed

- `CMakeLists.txt`
- `languages/buchar/sem/src/symbolic_pass.cpp`
- `languages/buchar/sem/src/json_hooks.cpp`
- `languages/buchar/lowering/src/lower_ops.cpp`
- `tests/buchar/cases/compile/t1333_listing_bound_to_expr_at_limit/` (new)
- `tests/buchar/cases/compile/t1334_init_folds_pi_and_e/` (new)
- `tests/buchar/cases/compile/t1335_expr_floor_ceil/` (new)
- `tests/buchar/cases/compile/t1336_table_past_listing_limit/` (new)
- `docs/languages/buchar/design_visions_and_plans.md`
- `docs/languages/buchar/implementation_constraints.md`
- `docs/references/development/engineering_constraints.md`
- `docs/references/phases/buchar-8-3.md`
- `docs/todo.md`
- `docs/references/development/logs/buchar-3-18.md`,
  `buchar-3-18.spec.md` (moved from `docs/references/phases/`)

## Generated files regenerated

`out/generated/` for BUCHAR, PASCALLI and BUBAS before the first Dev build. No
canonical grammar or JSON changed, so nothing was submitted.
`out/docs/phase_index.md` regenerated.

## Validated

- Dev and Stable reconfigured and built with no warning; all four CLIs in
  both trees report `SizeOfStackReserve` 0x800000.
- Reproduced first, on Dev: `tab800` crashed silently (700 compiled), as did
  an 800-element `array` literal; `@init` with `pi` gave B0106; the `floor`
  call gave the uncoded message. Every reproduction now compiles with the
  right value, and 4096 elements pass as an `expr`-bound `@table`, an
  `expr`-bound `{...}`, a `list` from `@table`, and an `array` literal.
- `t1333`, `t1334`, `t1335`: goldens written under parity; Stable's output
  matches each byte for byte.
- BUCHAR compile, hardcoded, before the new cases: 1754 passed, 0 failed, so
  no existing golden moved for items 2 and 3.
- Parity, Dev: BUCHAR compile 1757 passed, BUCHAR frontend 201, PASCALLI
  frontend 80, PASCALLI compile 272, BUBAS frontend 30, BUBAS compile 147;
  0 failed in each.
- `t1336`: golden written under parity, carrying `error[B0098]` at the
  operator; it passes on Stable too. No other golden or page quoted the
  message. BUCHAR compile parity afterwards: 1758 passed, 0 failed.
  `check_diagnostic_codes.py` OK.
- `validate_agent_docs.py` OK; `git diff --check` clean.

## Remaining risk

- A program `bucle run` JITs runs on the compiler's thread and now has 8 MiB of
  stack, while the same program emitted as an executable has the 1 MB
  default, so deep recursion can pass under `run` and overflow as an
  executable.
- A walk still recurses per element, so a source literal far past 4096
  elements can still overflow 8 MiB. Measured headroom is about four times the
  limit.
- `round` and `trunc` in an `expr` body still get the uncoded
  program-lifetime-storage message; they return `int`, which the f64
  expansion does not compute. Owned by no phase.
- The B0098 range refusal names the operator `@...`, not `@table`, `@sum` or
  `@product`, because the shared range reader does not know its caller.
  Wording, so `BUCHAR/8-3`'s kind of change; owned by no phase.
