<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-24 - `@dimcheck` folds a body group binding

**Commit:** `8aa88040` (2026-10-29)

The `@dimcheck` fold over a `derive` body read single bindings only and skipped
`expr {pm, Hp} = Legendre(L, v, p);`, so each target became a free generator of
its own. In `Ham(L, v, p)` with `expr H = Hp + v;`, the discovery form reported
*"requires dim(Hp) / dim(v) == dimensionless"* instead of folding `Legendre`,
and a dimensional fault inside the callee was not reached through the group.
Found by `BUCHAR/3-23`.

## What changed

No class. Semantics only; the grammar, lowering and runtime did not change, and
nothing was regenerated beyond the routine first-build regeneration.

- `languages/buchar/sem/src/symbolic_pass.cpp`:
  - `readBodyGroup` reads a body group's targets and resolves its callee,
    refusing a callee that is not a `derive` and a target count that is not the
    callee's output count (B0078). It is what `bindBodyGroup` did first, moved
    out so the replay and the `@dimcheck` fold refuse a group in the same words
    at the same node, and `VM::error` keeps one copy.
  - `dimOfBody` folds a body group's callee with `dimOfBody` at the argument
    dimensions, the path a single binding calling the same recipe takes, and
    binds each target to one output, replacing a helper of the same name. A
    callee whose fold fails gives each target no dimension, as a single
    binding's does. A refused group fails the check.
- `docs/todo.md`: the entry is removed.

## Behaviour change

The discovery form above now reports *"requires dim(p) * dim(v) / dim(L) ==
dimensionless, dim(p) == dimensionless"*, and `H` has `dim(p) * dim(v)`. A
dimensional fault inside a group's callee is reported in the callee's body. A
body group whose count does not match, in a recipe `@dimcheck` checks, is B0078
from the check even if no binding site replays the recipe.

## Cases

- `t1378_derive_body_group_dimcheck`: `@dimcheck[p = L/v]` passes through a
  group whose targets are each added to a quantity of their dimension, and the
  recipe runs.
- `t1379_derive_body_group_dimcheck_error`: a fault inside the callee is B0103
  in the callee's body.
- `t1380_derive_body_group_dimcheck_discovery`: the discovery form folds the
  callee's relation onto the caller.

## Validation

- All three languages were regenerated before the first Dev build. The
  `build-llvm-mingw-release-dev` and `build-llvm-mingw-release-stable` builds
  have no warnings.
- `test.py run buchar compile --strategy parity --build dev`: 1812 passed,
  0 failed, including the three new cases. Their goldens were written through
  `test.py update --write-missing`, which enforces parity, and converted to LF.
- `test.py run buchar frontend --strategy parity --build dev`: 201 passed,
  0 failed.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- `check_diagnostic_codes.py`, `validate_agent_docs.py` and `git diff --check`
  pass.

## Remaining risk

- A named argument in a body group's call is refused by the replay and read
  positionally by the fold, as a single binding's call already is.
