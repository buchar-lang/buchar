<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/LOWER-FIX-8 - a pointer type names a type declared after it

**Commit:** `050f327b` (2026-11-09)

`type PNode = ^TNode; TNode = record v: integer; next: PNode; end;` and the
self-referential `next: ^TNode` inside `TNode` failed `type 'TNode' is used
before its declaration`, so no linked structure could be declared. Types
resolve in one post-order walk, which reaches `^TNode` before `TNode` has a
type. A pointer's target may now be declared later in the same `type`
section, as Pascal allows for pointer types only; every other forward use is
still reported.

| Use of a type before its declaration | Before | Now |
| --- | --- | --- |
| `PNode = ^TNode`, then `TNode` in the same section | refused | the pointer points at `TNode` |
| `next: ^TNode` inside `TNode`, `next: PNode` | refused | a record that points at itself |
| `PA = ^TA; PB = ^TB`, each record pointing at the other; `PSelf = ^PSelf` | refused | declared |
| the same, in a routine's own `type` section | refused | declared |
| `array[1..2] of TLate`, `procedure(p: TLate)` | refused | refused |
| `^TOther` with `TOther` in a later `type` section; `var q: ^TAfter` | refused | refused |
| `PBad = ^TBad` with `TBad = nosuch` | `TBad` reported, then `^TBad` | `TBad` reported only |

## How

- **Semantics, the name.** `hook_pascalli_check_type_name` no longer reports a
  type whose declaration it has not reached when the name is the target of a
  pointer type inside the section that declares it. It finds that section
  from the symbol's scope owner and leaves the name typed `error`, as before.
  The search runs only on that path, which a program without a forward use
  never takes.
- **Semantics, the section.** A new `resolve_types` rule on
  `TypeAliasDeclarationBlockASTNode` calls the new
  `hook_pascalli_resolve_forward_pointers`, which post-order runs after every
  item of the section. For each pointer type in it whose target is still
  `error` and names a type that section declares, it types the target and
  sets the pointer type's `pointeeType` in place. Pointer types are not
  interned, so every alias, field and variable already holding the pointer
  sees the target. It looks the name up in the scope the walker recorded for
  the target, which is the scope the first hook used, in both modes.
- **The type graph is now cyclic.** A record whose field points at the record
  is the cycle record - pointer - record. Two walks followed `pointeeType`:
  - `areTypesStructurallyEquivalent` keeps the pointer pairs whose targets it
    is comparing and takes a pair met again as equivalent. Two records of one
    shape that each point at themselves were an endless recursion; they are
    now equivalent, as the same records without the pointer already were.
  - `bir_type` keeps the pointer types whose targets it is mapping and maps
    one met again to a BIR pointer to `i8`. LLVM pointers are opaque, so the
    element never reaches the emitted code; an acyclic pointer maps as before.
  Every other recursive walk over sem types stops at a pointer: ARC
  ownership, witness keys, `.bud` schemas and the sem printer.

## Files changed

- `languages/pascalli/sem/src/json_hooks.cpp`: `node_is`, `find_node_below`,
  `section_declares`, `is_forward_pointer_target`, the exception in
  `hook_pascalli_check_type_name`, and
  `hook_pascalli_resolve_forward_pointers` with its registration.
- `languages/pascalli/sem/include/bucle/langs/pascalli/sem/json_hooks.hpp`: the
  new hook's declaration.
- `languages/pascalli/sem/pascalli_sem.json`: rule
  `type_section_forward_pointers` in `resolve_types`.
- `languages/pascalli/sem/src/passes.cpp`, `languages/pascalli/sem/src/package.cpp`:
  regenerated and submitted.
- `src/compiler/sem/helpers.cpp`: `areTypesStructurallyEquivalent` through
  `equivalentUnder` and `OpenPointerPair`.
- `src/compiler/lowering/ops/lower_ops.cpp`: `OpenPointerType` and the
  pointer arm of `bir_type`.
- `tests/pascalli/cases/compile/forward_pointer_linked_structures_balanced`:
  new heap-balanced case covering every accepted row.
- `tests/pascalli/cases/compile/forward_pointer_target_error`: new case
  covering every refused row.
- `tests/pascalli/cases/compile/unknown_type_name_error`: its two
  `used before its declaration` diagnostics, at `PNode = ^TNode` and
  `next: ^TNode`, were the defect and are gone; every other diagnostic is
  unchanged. Its comment says so in the same number of lines.
- `docs/todo.md`: the entry removed.

The entry also asked to re-record `var_argument_selector_balanced`'s
`expected.ll`. `PASCALLI/LOWER-FIX-7` had already done it, and the case passes
`--deep` on Dev, so it was not touched.

## Generated files regenerated

- `bucle gen` for all three languages with a freshly built Stable compiler
  before the first Dev build, both binaries having predated the baseline's
  merges; `bucle gen --language pascalli` after the JSON rule.
- `bucle submit --language pascalli --what all`: only `passes.cpp` and
  `package.cpp` changed.
- `out/docs/phase_index.md` with `python tests/docs/generate_phase_index.py`.

## Validated

- Reproduced on the baseline Stable compiler first: both forms failed
  `type 'TNode' is used before its declaration`.
- The new cases by hand in hardcoded mode: each value checked against the
  source. The two-record, self-pointer and twin cycles compile and run without
  recursing forever.
- Dev and Stable builds: passed, warning-free.
- `--strategy parity` on Dev: PASCALLI frontend 87, PASCALLI compile 365, BUBAS
  frontend 32, BUBAS compile 150, BUCHAR frontend 203, BUCHAR compile 1831. No
  failure.
- `--strategy parity --deep` PASCALLI compile on Dev: 365 passed, no failure.
- `test.py idempotence --build dev` for all three languages: passed.
- `--strategy parity` on Stable: PASCALLI frontend 87, PASCALLI compile 365. No
  failure.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: OK.

## Remaining risk

- **The section search walks the scope owner's subtree** once per forward
  pointer target, so a program with many of them in a large unit pays a
  linear search for each. No program without a forward use pays anything.
- **Records are compared by structure**, so two records of one shape that
  point at themselves are assignable to each other, as two such records
  without the pointer already were. Pascal compares them by name.
- **`PSelf = ^PSelf` is accepted**, as a pointer whose target is its own type.
  It falls under the same rule, and this phase did not check whether other
  Pascal compilers refuse it.
