<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/1-29 - close four silent semantic failures

**Commit:** `e0c22e12` (2026-09-08)

Four source forms now reach a definite semantic result before lowering. Tuple
subscripts and top-level `return` statements produce located diagnostics;
calling a user-defined non-record type name produces a located constructor
diagnostic instead of corrupting collection storage; and scalar `floor` and
`ceil` preserve a physical quantity's dimension, matching their `_into` forms.
The implementation remains in BUCHAR's handwritten semantic hook layer, so no
language policy moved into core and both compilation modes share it.

**Files changed** - `languages/buchar/sem/src/json_hooks.cpp`;
`tests/buchar/cases/compile/t849_map_into_dimensions/main.bu`; four new parity
cases `t1025_tuple_subscript_error`, `t1026_top_level_return_error`,
`t1027_alias_constructor_error`, and `t1028_floor_ceil_quantity`; and the phase
tracking documents.

**Generated files regenerated** - refreshed the BUCHAR, PASCALLI, and BUBAS Dev
generated trees before the build; no tracked language product changed.
`docs/references/development/phase_index.md` was regenerated after closure.

**Validated** - `cmake --preset llvm-mingw-release-dev` and
`cmake --build --preset build-llvm-mingw-release-dev` pass. The four new cases
pass targeted parity under `--deep` (the harness reports no deep goldens for
them); nine adjacent constructor, tuple, return, and math cases pass hardcoded
execution; the complete BUCHAR compile parity suite passes 1,006/1,006; and
BUCHAR generation is idempotent with all 66 indexed files matching Stable.

**Remaining risk** - none known. Named aliases remain intentionally unavailable
as constructors; their underlying source-shaped type constructor is the
supported spelling.
