<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-SEX-1 (step 1) — Grammar: `->` → `:` in symbolic result-type annotation

**Commit:** (pending)

**Summary:** Replaced `'->'` with `':'` in the `<let_sym_result_type_opt>` BGSYN
rule so that `let energy(x, v): joule = ...` uses the same `:` separator as all
other typed declarations. Updated the two existing symbolic-decl test sources to
match. Fixed two infrastructure issues uncovered during validation: a stash
artefact had removed `block_integrity_pass.cpp` from `buchar_init.cmake` (causing
a linker error); `harness_common.py` was looking in `clang-release-win` instead
of the current `clang-release-dev-win` build directory.

**Changes:**

- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — `'->'` → `':'`
  in `<let_sym_result_type_opt>`; updated rule comment.
- `languages/buchar/parser/src/rules/buchar_declarations.cpp` (+ 58 other
  generated files) — regenerated via `bucle gen/submit`.
- `tests/buchar/sem/t20_symbolic_decl/main.bu` — `-> joule` → `: joule`.
- `tests/buchar/sem/t52_expression_type/main.bu` — `-> joule` → `: joule`.
- `docs/todo.md` — added BUCHAR-SEX roadmap (SEX-1 through SEX-5).
- `languages/buchar/cmake/buchar_init.cmake` — restored `block_integrity_pass.cpp`
  to `_BUCHAR_HW_SRCS` (was accidentally removed by a stash artefact).
- `tests/harness/python/harness_common.py` — added `clang-release-dev-win` as
  the first candidate in `find_bucle()` so the harness uses the dev-preset binary.

**Generated files regenerated:** Yes — 59 files via `bucle gen --language buchar`
+ `bucle submit --language buchar --what all`.

**Validated:** `python tests/buchar/harness/run_compile.py` — 171/171 OK.

**Remaining risk:** `clang-release-win` build tree is stale (old grammar); it
will remain so until rebuilt with the stable preset. Does not affect dev work.

---
