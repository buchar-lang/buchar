<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-17A - Lazy foreach iterable descriptor + selected views

**Commit:** `6660f8cd` (2026-07-16)

Implemented the approved Option 2 design for robust BUCHAR `for x in <collection>`
iteration and the first executable `.select(rule)` surface.

- Added semantic iteration facts to `sem::Context` and BUCHAR hooks so `range`,
  collection foreach, and selected collection foreach are classified before
  lowering.
- Added deferred child traversal for semantic passes so `ForASTNode.RANGE` types
  before `ForASTNode.BODY`, preserving correct loop-variable typing.
- Added BUCHAR Tier-C `buchar_lower_for_in`, with dynamic and generated hardcoded
  parity, walking arrays/dynarrays/lists/sets/strings and selected views over
  original storage where addressable.
- Added runtime helpers for set slot iteration and string byte iteration.
- Added parity cases `t349_foreach_collections`, `t350_foreach_select`, and
  `t351_foreach_non_iterable_error`.

**Generated files regenerated:** yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what all`.

**Validated:** `cmake --preset "clang-cl-release (buchar/dev)"`; `cmake --build
--preset "build-clang-cl-release-(buchar/dev)"`; focused BUCHAR harness cases
`t349_foreach_collections`, `t350_foreach_select`, `t351_foreach_non_iterable_error`;
full `python tests/buchar/harness/run_compile.py`; `cmake --preset
"clang-cl-release (buchar/stable)"`; `cmake --build --preset
"build-clang-cl-release-(buchar/stable)"`.

**Remaining risk:** plain collection loop bindings are immutable borrowed reads;
explicit mutable alias syntax and structural-mutation invalidation rules remain
future design gates. `.select` currently accepts executable `def(T) -> bool`
predicates only; symbolic-expression predicates remain intentionally rejected.
