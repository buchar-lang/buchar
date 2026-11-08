<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/SEM-FIX-5 - a type name that names no type is reported where it is written

**Commit:** `929563cb` (2026-11-08)

A type name that resolved to nothing was typed `error`. Every compatibility
check admits that type, so the declaration compiled and its uses either
compiled or reached lowering untyped. Each one is now a located semantic error
at the name (SG1), wherever a type is written: an alias, an array element, a
record field, a set base, a pointer target, a variable, a parameter and a
function result.

| Written | Before | Now |
| --- | --- | --- |
| `q: foo`, `TBad = foo`, `array[1..2] of bar`, `f: baz`, `set of qset`, `^nosuch`, `a: qux`, `function Give: quux` | compiled; `q := 2` and `q := @x` passed | `unknown type 'foo'` |
| `pp: pointer` (PASCALLI has no untyped pointer) | compiled; `pp := @x` passed | `unknown type 'pointer'` |
| `vv: void` | the program exited 3 with no message | `unknown type 'void'` |
| `ee: error` | compiled and ran | `unknown type 'error'` |
| `xx: x` of a variable, `lim: Limit` of a constant | compiled | `'x' is a variable, not a type` |
| `PNode = ^TNode` before `TNode`, and `next: ^TNode` inside `TNode` | the pointer pointed at `error`: `n^.v := 3` stored nothing, `writeln(n^.v)` failed in lowering | `type 'TNode' is used before its declaration` |

The last row is not a forward pointer type made to work. Pascal allows one, but
PASCALLI resolves types in one post-order walk and never did; the silent
pointer to `error` is now refused, and the feature is queued in `docs/todo.md`.

## How

- **A PASCALLI hook after `set_type_from_scalar_field`.**
  `hook_pascalli_check_type_name` runs in the `type_specification_item` rule of
  `resolve_types`. It looks the name up as the core op does (the enclosing
  scopes, then the used units' scopes) and words the diagnostic by what it
  finds: nothing, a symbol of another kind, or a type whose `declaredType` is
  not yet set, which is a use before the declaration.
- **`void` too.** The core op resolves `void` to the builtin void type, which
  PASCALLI cannot spell. A type the program itself names `void` takes its
  declared type instead of the builtin.
- **An alias whose type failed is reported once.** Core `resolve_type_alias`
  returned early on an `error` type, so the alias kept a null `declaredType`
  and every use of it would have read as a use before its declaration. It now
  stores `error`, so `w: TBad` reports nothing beyond `foo`. Only PASCALLI
  calls this op.
- The core op itself is unchanged, because BUCHAR overrides its `error` result
  in a later hook. The hook is one new step in canonical `pascalli_sem.json`,
  regenerated and submitted.

## Files changed

- `languages/pascalli/sem/pascalli_sem.json`: the hook step.
- `languages/pascalli/sem/src/json_hooks.cpp`,
  `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`:
  the hook, its declaration and its registration.
- `src/compiler/sem/ops/sem_ops.cpp`: a failed alias is typed `error`.
- `languages/pascalli/sem/src/package.cpp`,
  `languages/pascalli/sem/src/passes.cpp`: submitted generated products.
- `tests/pascalli/cases/compile/unknown_type_name_error`: new `expect_error`
  case, with empty `--deep` goldens like its siblings. It covers every row
  above, the alias reported once, and a case-insensitive alias use that must
  not be reported.
- `docs/todo.md`: the entry removed, and the forward pointer type queued.

No existing golden moved.

## Generated files regenerated

- `bucle gen` for all three languages, before the first Dev build and after the
  JSON change; `bucle submit --language pascalli --what all`, which moved only
  `package.cpp` and `passes.cpp`.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Every row reproduced on the unchanged Stable compiler first.
- Dev and Stable builds: passed, warning-free.
- The new case's diagnostics are identical in hardcoded and dynamic mode.
- `--strategy parity --deep` on Dev: PASCALLI compile 357 passed. No failure.
- `test.py diagnose --build dev`: all six suites passed (PASCALLI frontend 87
  and compile 357, BUBAS frontend 32 and compile 150, BUCHAR frontend 203 and
  compile 1827), and so did regeneration idempotence. Dev/Stable equivalence:
  76 PASCALLI, 51 BUBAS and 66 BUCHAR indexed files match the Stable tree.
- `--strategy parity --deep` on Stable: PASCALLI compile 357, PASCALLI
  frontend 87. No failure.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **A forward pointer type is refused.** `PNode = ^TNode` before `TNode` was
  silently broken and is now an error, so no linked structure can be declared
  until the queued entry in `docs/todo.md` resolves a pointer's target after
  its `type` section.
