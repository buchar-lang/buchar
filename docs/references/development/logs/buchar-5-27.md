<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-27 - inline layout for a nested value aggregate element

**Commit:** `2349c0c3` (2026-08-18)

Nested static arrays now reserve each element's complete inline buffer instead
of laying out the outer array as a run of decayed pointers. The language and
core sem-to-BIR mappings recurse through the inline type in parallel, while
single and grouped declarations and `own` parameter copy-in allocate with the
same element stride. Recursive literal storage follows that layout as well.

Static-array subscripts and folded record-field subscripts now GEP by the inline
element type and propagate an aggregate address through chained indexing; only
the final scalar leaf is loaded. The temporary semantic rejection of
`array[array[T, n], m]` is removed. Existing `array[T, n, m]` layout and record
field offsets are unchanged.

**Files changed** — the shared and BUCHAR sem-to-BIR type mappings; BUCHAR
static-array declaration, parameter copy-in, literal, and subscript lowering;
the static-array semantic resolver; t737, converted from a diagnostic case to a
behavioral hardcoded/dynamic parity case; `docs/todo.md`, this completion record,
and the generated phase index. The closed phase specification was removed.

**Generated files regenerated** — t737's stdout golden replaced its diagnostic
golden, and the phase index was regenerated. No generated compiler or language
products changed because the implementation is handwritten.

**Validated** — the `clang-cl-release (buchar/dev)` release build passed.
Focused deep parity passed for t737, including direct and grouped declarations,
nested literals, `own` copy independence, and folded record-field indexing.
Focused parity also passed the established rank-N, record/array-member, and
narrow-integer array cases. The complete BUCHAR compile parity suite passed
728/728 after the final implementation change. The first focused parity run
failed because the recursive literal helper still used the decayed stride; that
site was corrected, and all subsequent focused and complete runs passed.

**Remaining risk** — none known within the phase scope.
